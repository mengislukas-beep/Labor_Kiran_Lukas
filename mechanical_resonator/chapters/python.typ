=== Manual LIA

```python
# %%
import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit
from scipy.differentiate import jacobian

# %%
frequency = np.array([750, 770, 780, 790, 795, 800, 805, 810, 815, 820, 830, 850, 870, 900]) #from 700Hz to 1200Hz

x =     np.array([217, 334, 452, 695, 950, 1475, 2005, -181, -1158, -933, -556, -305, -218, -149]) #pm 10 mV
y =     np.array([158, 227, 293, 415, 525, 689, 325, -2096, -1499, -936, -460, -221, -143, -90])  #pm 10 mV
r =     np.array([269, 404, 538, 810, 1086, 1631, 2047, 2105, 1895, 1324, 723, 383, 261, 175])  #pm 10 mV
phase = np.array([100, 95, 91, 86, 80, 69, 24, -265, -355, -375, -390, -402, -407, -414]) #pm 10 mV

r = r / 1000
phase = phase / 1000

for i in range(len(frequency)):
    print(f'[${phase[i] * 1000} pm 10$],')


# %%
def resonance_curve_model (w, p_scale, p_omega_0, p_damp):
    return p_scale / np.sqrt((p_omega_0**2 - w**2)**2 + (w * p_damp)**2)

# %%
p0 = np.array([2500000, 810, 15])
sigma = np.ones(len(r)) * 0.01
popt, pcov = curve_fit(resonance_curve_model, frequency * 2 * np.pi, r, p0=p0, sigma=sigma, absolute_sigma=True)
scale = popt[0]
omega_0 = popt[1]
damp = popt[2]

print(popt)
print(pcov)
print('scale =', scale, '+-', np.sqrt(pcov[0, 0]))
print('omega_0 =', omega_0 / (2 * np.pi), '+-', np.sqrt(pcov[1, 1]) / (2 * np.pi))
print('damp =', damp, '+-', np.sqrt(pcov[2, 2]))

# %%
def resonance_curve (w):
    return scale / np.sqrt((omega_0**2 - w**2)**2 + (w * damp)**2)

# %%
plt.title('resonance curve manual data')
plt.xlabel('frequency [Hz]')
plt.ylabel('R [V]')
plt.plot(frequency, r, marker='o', linestyle='', label='data points')
plt.plot(np.linspace(np.min(frequency), np.max(frequency), 10000), resonance_curve(np.linspace(np.min(frequency), np.max(frequency), 10000) * 2 * np.pi), label='fit')
#plt.plot(frequency, resonance_curve_model(frequency * 2 * np.pi, scale, omega_0, 20))
plt.errorbar(frequency, r, sigma, linestyle='', capsize=10, color='r', label='error')
plt.legend()

# %%
def phase_curve_model (w, p_omega_0, p_damp, aa, bb):
    return aa * ((-np.arctan(w * p_damp / (p_omega_0**2 - w**2)) + np.pi) % (np.pi) - np.pi / 2) + bb

# %%
sigma = np.ones(len(frequency)) * 0.01 # 10mV error in radian
p0 = np.array([omega_0, damp, 0.2, -0.1])
popt, pcov = curve_fit(phase_curve_model, frequency * (2 * np.pi), phase, sigma=sigma, p0=p0, absolute_sigma=True)
omega_0_phase = popt[0]
damp_phase = popt[1]
a = popt[2]
b = popt[3]


print(popt)
print(pcov)
print('omega_0 =', omega_0_phase / (2 * np.pi), '+-', np.sqrt(pcov[0, 0]))
print('damp =', damp_phase, '+-', np.sqrt(pcov[1, 1]))
print('a =', a, '+-', np.sqrt(pcov[2, 2]))
print('b =', b, '+-', np.sqrt(pcov[3, 3]))

# %%
def phase_curve (w):
    return a * ((-np.arctan(w * damp_phase / (omega_0_phase**2 - w**2)) + np.pi) % (np.pi) - np.pi / 2) + b

# %%
plt.title('resonance curve of phase manual data')
plt.xlabel('frequency [Hz]')
plt.ylabel('phase [V]')
plt.plot(frequency, phase, marker='o', linestyle='', label='data points')
plt.plot(np.linspace(np.min(frequency), np.max(frequency), 100), phase_curve(np.linspace(np.min(frequency), np.max(frequency), 100) * (2 * np.pi)), label='fit')
plt.errorbar(frequency, phase, sigma, linestyle='', capsize=8, color='r', label='error')
plt.legend()

# %%


# %%
fixed_damp = 19.2

def resonance_curve_model_2 (w, p_scale, p_omega_0):
    return p_scale / np.sqrt((p_omega_0**2 - w**2)**2 + (w * fixed_damp)**2)

# %%
p0 = np.array([600000, 810 * 2 * np.pi])
sigma = np.ones(len(r)) * 0.01
popt, pcov = curve_fit(resonance_curve_model_2, frequency * 2 * np.pi, r, p0=p0, sigma=sigma, absolute_sigma=True, maxfev=10000)
new_scale = popt[0]
new_omega_0 = popt[1]

print(popt)
print(pcov)
print('scale =', new_scale, '+-', np.sqrt(pcov[0, 0]))
print('omega_0 =', new_omega_0 / (2 * np.pi), '+-', np.sqrt(pcov[1, 1]) / (2 * np.pi))

# %%
plt.title('resonance curve manual data (fixed damp = 19.2)')
plt.xlabel('frequency [Hz]')
plt.ylabel('R [V]')
plt.plot(frequency, r, marker='o', linestyle='', label='data points')
plt.plot(np.linspace(np.min(frequency), np.max(frequency), 10000), resonance_curve_model_2(np.linspace(np.min(frequency), np.max(frequency), 10000) * 2 * np.pi, new_scale, new_omega_0), label='fit')
#plt.plot(frequency, resonance_curve_model(frequency * 2 * np.pi, scale, omega_0, 20))
plt.errorbar(frequency, r, sigma, linestyle='', capsize=10, color='r', label='error')
plt.legend()

``` 


=== Frequency Sweep
```python

# %%
import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit
from scipy.differentiate import jacobian

# %%
tau = (2 * np.pi)

data = np.loadtxt('datasets/sweep2.csv', delimiter=',', comments='%')
print(np.shape(data))

frequency = data[:, 0]
amplitude = data[:, 1]
phase = data[:, 2]

r = 10**(amplitude / 20)

cut = 100

fig0 = plt.figure()
ax = fig0.add_subplot(111)
ax.set_title('Amplitude sweep 1')
ax.set_xlabel('frequency [Hz]')
ax.set_ylabel('amplitude [dBm]')
ax.plot(frequency, amplitude)
fig00 = plt.figure()
ax = fig00.add_subplot(111)
ax.set_title('Phase sweep 1')
ax.set_xlabel('frequency [Hz]')
ax.set_ylabel('phase [deg]')
ax.plot(frequency, phase)

# %%
def resonance_curve_model (w, p_scale, p_omega_0, p_damp):
    return p_scale / np.sqrt((p_omega_0**2 - w**2)**2 + (w * p_damp)**2)

# %%
fftA = np.fft.fft(r)
fftA[60: -60] = 0
rr = np.abs(np.fft.ifft(fftA))
noise = r - rr

sigma = np.ones(len(r))
for i in range(50, len(sigma) - 50):
    sigma[i] = np.std(noise[i - 30: i + 30])

fig = plt.figure(figsize=(6, 4))
ax = fig.add_subplot(111)
ax.set_title('sweep 2 noise of amplitude sweep with local std')
ax.set_xlabel('frequency [Hz]')
ax.set_ylabel('amplitude [V]')
ax.plot(frequency[cut: -cut], noise[cut: -cut])
ax.plot(frequency[cut: -cut], sigma[cut: -cut])
ax.axhline(0, color='#99FF44', linestyle='--', linewidth='1')
figg = plt.figure(figsize=(6, 4))
ax = figg.add_subplot(111)
fromm = 1500
too = 1600
ax.set_title('sweep 2 filtered curve (fft)')
ax.set_xlabel('frequency [Hz]')
ax.set_ylabel('amplitude [V]')
ax.plot(frequency[fromm: too], r[fromm: too])
ax.plot(frequency[fromm: too], rr[fromm: too])

# %%
p0 = np.array([2500000, 810, 15])
popt, pcov = curve_fit(resonance_curve_model, frequency[cut: -cut] * tau, r[cut: -cut], p0=p0, sigma=sigma[cut: -cut], absolute_sigma=False)
scale = popt[0]
omega_0 = popt[1]
damp = popt[2]

print(popt)
print(pcov)
print('scale =', scale, '+-', np.sqrt(pcov[0, 0]))
print('omega_0 =', omega_0 / tau, '+-', np.sqrt(pcov[1, 1]) / tau)
print('damp =', damp, '+-', np.sqrt(pcov[2, 2]))

# %%
def resonance_curve (w):
    return scale / np.sqrt((omega_0**2 - w**2)**2 + (w * damp)**2)

# %%
plt.title('resonance curve with fit (sweep 1)')
plt.xlabel('frequency [Hz]')
plt.ylabel('volts [V]')
plt.plot(frequency, r, marker='.', markersize='3', linestyle='', label='data')
plt.plot(np.linspace(np.min(frequency), np.max(frequency), 10000), resonance_curve(np.linspace(np.min(frequency), np.max(frequency), 10000) * tau), label='fit', linewidth=1.5)
plt.legend()

# %%
def phase_curve_model (w, p_omega_0, p_damp, bb):
    return 180 / np.pi * ((np.arctan(w * p_damp / (p_omega_0**2 - w**2)) + np.pi) % (np.pi) - np.pi / 2) + bb

# %%
#fftA = np.fft.fft(phase)
#fftA[60: -60] = 0
#phasee = np.real(np.fft.ifft(fftA))

phasee = phase.copy()
for i in range(10, len(phase) - 10):
    phasee[i] = np.sum(phase[i - 10: i + 10]) / 20

phase_noise = phase - phasee

sigma = np.ones(len(phase))
for i in range(50, len(sigma) - 50):
    sigma[i] = np.std(phase_noise[i - 30: i + 30])

fig2 = plt.figure(figsize=(6, 4))
ax = fig2.add_subplot(111)
ax.set_title('sweep 2 noise of phase sweep with local std')
ax.set_xlabel('frequency [Hz]')
ax.set_ylabel('phase [deg]')
ax.plot(frequency[cut: -cut], phase_noise[cut: -cut])
ax.plot(frequency[cut: -cut], sigma[cut: -cut])
ax.axhline(0, color='#99FF44', linestyle='--', linewidth='1')
figg2 = plt.figure(figsize=(6, 4))
ax = figg2.add_subplot(111)
fromm = 1400
too = 1500
ax.set_title('sweep 2 filtered curve (moving average over 20 datapoints)')
ax.set_xlabel('frequency [Hz]')
ax.set_ylabel('phase [deg]')
ax.plot(frequency[fromm: too], phase[fromm: too], label='data points')
ax.plot(frequency[fromm: too], phasee[fromm: too], label='cleaned signal')

# %%
p0 = np.array([omega_0, damp, -55])
popt, pcov = curve_fit(phase_curve_model, frequency[cut: -cut] * tau, phase[cut: -cut], sigma=sigma[cut: -cut], p0=p0, absolute_sigma=False)
omega_0_phase = popt[0]
damp_phase = popt[1]
b = popt[2]

print(popt)
print(pcov)
print('omega_0 =', omega_0_phase / tau, '+-', np.sqrt(pcov[0, 0]) / tau)
print('damp =', damp_phase, '+-', np.sqrt(pcov[1, 1]))
#print('a =', a, '+-', np.sqrt(pcov[2, 2]))
print('b =', b, '+-', np.sqrt(pcov[2, 2]))

# %%
def phase_curve (w):
    return 180 / np.pi * ((np.arctan(w * damp_phase / (omega_0_phase**2 - w**2)) + np.pi) % (np.pi) - np.pi / 2) + b

# %%
plt.title('resonance phase curve with fit (sweep 1)')
plt.xlabel('frequency [Hz]')
plt.ylabel('phase [deg]')
plt.plot(frequency, phase, marker='.', linestyle='', markersize=2, label='data')
plt.plot(np.linspace(np.min(frequency), np.max(frequency), 100), phase_curve(np.linspace(np.min(frequency), np.max(frequency), 100) * tau), label='fit')
plt.legend()



```

=== Ringdown
```python
# %%
import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit
from scipy.differentiate import jacobian

# %%
data = np.loadtxt('datasets/ringdown1.csv', delimiter=',', comments='%')
print(np.shape(data))

time = data[:, 0]
r = data[:, 1]

t_rel = np.array([815, 870]) # ringdown1
#t_rel = np.array([355, 450]) # ringdown2

# %%
fig0 = plt.figure(figsize=(7, 3))
plt.title('ringdown 1 curve')
plt.xlabel('time [s]')
plt.ylabel('R [V]')
plt.plot(time[t_rel[0] - 40: t_rel[1] + 40], r[t_rel[0] - 40: t_rel[1] + 40], linestyle='', marker='.')
#plt.plot(time[t_rel[0]: t_rel[1]], r[t_rel[0]: t_rel[1]], linestyle='', marker='.')

# %%
def ringdown_model (t, t_0, gamma):
    return t_0 * np.exp(-gamma * t / 2)

# %%
popt, pcov = curve_fit(ringdown_model, time[t_rel[0]: t_rel[1]], r[t_rel[0]: t_rel[1]], absolute_sigma=False)

damp = popt[1]
print('damp =', damp, '+-', np.sqrt(pcov[1, 1]))
print('x_0 =', popt[0] / 10**6, '+-', np.sqrt(pcov[0, 0]) / 10**6)
print(popt)
print(pcov)


# %%
fig = plt.figure(figsize=(7,4))
plt.title('ringdown 2 fit')
plt.xlabel('time [s]')
plt.ylabel('R [V]')
plt.plot(time[t_rel[0] - 40: t_rel[1] + 40], r[t_rel[0] - 40: t_rel[1] + 40], linestyle='', marker='.', markerfacecolor='none', label='data not considered fit')
plt.plot(time[t_rel[0]: t_rel[1]], r[t_rel[0]: t_rel[1]], linestyle='', marker='o', label='data considered for fit', color='g')
plt.plot(np.linspace(time[t_rel[0] - 10], time[t_rel[1] + 40], 1000), ringdown_model(np.linspace(time[t_rel[0] - 10], time[t_rel[1] + 40], 1000), popt[0], popt[1]), label='fit', color='orange')
plt.legend()

```