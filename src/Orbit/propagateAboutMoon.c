/*
 * propagateAboutMoon.c - MEX function for propagating satellite about Moon
 * Solves two-body problem using RK4 integration with lunar gravity
 *
 * Usage: [pos, vel] = propagateAboutMoon(r0, v0, tspan, dt)
 */

#include "mex.h"
#include <math.h>

#define MU_MOON 4902.8  /* Moon gravitational parameter (km^3/s^2) */

void twoBodyMoon(double *state, double *dstate) {
    double r = sqrt(state[0]*state[0] + state[1]*state[1] + state[2]*state[2]);
    double r3 = r * r * r;

    dstate[0] = state[3];
    dstate[1] = state[4];
    dstate[2] = state[5];

    dstate[3] = -MU_MOON * state[0] / r3;
    dstate[4] = -MU_MOON * state[1] / r3;
    dstate[5] = -MU_MOON * state[2] / r3;
}

void rk4StepMoon(double *state, double dt) {
    double k1[6], k2[6], k3[6], k4[6], temp[6];
    int i;

    twoBodyMoon(state, k1);

    for (i = 0; i < 6; i++) temp[i] = state[i] + 0.5*dt*k1[i];
    twoBodyMoon(temp, k2);

    for (i = 0; i < 6; i++) temp[i] = state[i] + 0.5*dt*k2[i];
    twoBodyMoon(temp, k3);

    for (i = 0; i < 6; i++) temp[i] = state[i] + dt*k3[i];
    twoBodyMoon(temp, k4);

    for (i = 0; i < 6; i++)
        state[i] += dt/6.0 * (k1[i] + 2*k2[i] + 2*k3[i] + k4[i]);
}

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double *r0, *v0, tspan, dt;
    double state[6];
    int nSteps, i;
    double *pos, *vel;

    if (nrhs != 4)
        mexErrMsgIdAndTxt("PropMoon:nrhs", "Four inputs required.");
    if (nlhs > 2)
        mexErrMsgIdAndTxt("PropMoon:nlhs", "Max two outputs.");

    r0 = mxGetDoubles(prhs[0]);
    v0 = mxGetDoubles(prhs[1]);
    tspan = mxGetScalar(prhs[2]);
    dt = mxGetScalar(prhs[3]);

    nSteps = (int)(tspan / dt) + 1;

    for (i = 0; i < 3; i++) {
        state[i] = r0[i];
        state[i+3] = v0[i];
    }

    plhs[0] = mxCreateDoubleMatrix(nSteps, 3, mxREAL);
    plhs[1] = mxCreateDoubleMatrix(nSteps, 3, mxREAL);
    pos = mxGetDoubles(plhs[0]);
    vel = mxGetDoubles(plhs[1]);

    for (i = 0; i < 3; i++) {
        pos[0 + i*nSteps] = state[i];
        vel[0 + i*nSteps] = state[i+3];
    }

    for (i = 1; i < nSteps; i++) {
        rk4StepMoon(state, dt);
        pos[i + 0*nSteps] = state[0];
        pos[i + 1*nSteps] = state[1];
        pos[i + 2*nSteps] = state[2];
        vel[i + 0*nSteps] = state[3];
        vel[i + 1*nSteps] = state[4];
        vel[i + 2*nSteps] = state[5];
    }
}
