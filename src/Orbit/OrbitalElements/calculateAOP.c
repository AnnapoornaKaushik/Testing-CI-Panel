/*
 * calculateAOP.c - MEX function to compute Argument of Perigee
 *
 * Usage: aop = calculateAOP(r, v)
 */

#include "mex.h"
#include <math.h>

#define MU 398600.4418
#define PI 3.14159265358979323846

void cross3(double *a, double *b, double *c) {
    c[0] = a[1]*b[2] - a[2]*b[1];
    c[1] = a[2]*b[0] - a[0]*b[2];
    c[2] = a[0]*b[1] - a[1]*b[0];
}

double dot3(double *a, double *b) {
    return a[0]*b[0] + a[1]*b[1] + a[2]*b[2];
}

double norm3(double *a) {
    return sqrt(a[0]*a[0] + a[1]*a[1] + a[2]*a[2]);
}

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double *r, *v;
    double h[3], n[3], e_vec[3];
    double r_mag, v_mag, n_mag, e_mag;
    double K[3] = {0, 0, 1};
    double aop;
    int i;

    if (nrhs != 2)
        mexErrMsgIdAndTxt("AOP:nrhs", "Two inputs required: r, v");

    r = mxGetDoubles(prhs[0]);
    v = mxGetDoubles(prhs[1]);

    r_mag = norm3(r);
    v_mag = norm3(v);

    /* Angular momentum */
    cross3(r, v, h);

    /* Node vector */
    cross3(K, h, n);
    n_mag = norm3(n);

    /* Eccentricity vector */
    for (i = 0; i < 3; i++)
        e_vec[i] = (v_mag*v_mag/MU - 1.0/r_mag)*r[i] - dot3(r, v)/MU * v[i];
    e_mag = norm3(e_vec);

    /* Argument of perigee */
    if (n_mag > 1e-10 && e_mag > 1e-10) {
        aop = acos(dot3(n, e_vec) / (n_mag * e_mag));
        if (e_vec[2] < 0) aop = 2*PI - aop;
    } else {
        aop = 0;
    }

    plhs[0] = mxCreateDoubleScalar(aop * 180.0 / PI);
}
