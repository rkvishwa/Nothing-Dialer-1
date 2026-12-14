package com.rkkvishva.nothing_dialer.shizuku;

import android.os.ParcelFileDescriptor;

interface ICallAudioCaptureService {
    void destroy() = 16777114;

    int startCapture(in ParcelFileDescriptor writeFd, int requestedSampleRate) = 1;

    void stopCapture() = 2;

    int getActiveSource() = 3;

    String getLastError() = 4;

    boolean wasClientSilenced() = 5;
}
