Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063263;
	b=uqYp8+ntvCMJdtV2v3hukjg4sUiX5z80IRmkYrMN0Gj5cGPxzeVjOnaKAe0iyoJSUXE5
	 ZztiEdRkV2c/twytrb8E6JiIuRdpYivg3KxFzYXz5sKMqaNoNSKet3yAOU7TPmSXDBJ2L
	 Zwn+qEeXOrvmBfSQNLE1l6QAIwX8LkHhLTez+hniCRTj1RDNaPNORMB/GGFfP759bRUhc
	 8Ted031Ey8Ab/Xqw84hS4t1NlWfZfGjPH6Wfa+q/w0WbG9qRyIf1DuMiJof/9fSFcupiA
	 IHBQ42GGrmNaeCk4jp/E5Z9lwCygbwnUajQz88EFUGUYxrYI9lQcQ+b4EgiIoh5EUwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
	b=DJBy8BMrCSzKHHDAfJbFphINCAp55SO5697zrs0S3+1NdA5wX4g68C39HOMv0RqTuZ7M
	 c/wVcQxAe1i6Y4oBJDshP5OO7xSypmVl+5UXro92gPHOSmG5LISMMLX4yZQdjtzP/Hh6/
	 6AgdYgPyQMO/HLfLffHp4kvx2ZI46bCG3kgiLPA+L1SvS91asDhZBN51J/9GiBSTGh48o
	 6JCTCCBvoNr3NYj2ZKLpovddrsVG86aQEwh1SBs0UH8beC47cN1okOpY9Vl0KZ+cpgkOS
	 nsWhAMSztU9dPgqD69MRguXyrYuTmEVNn2kTuH4vw2JNbkmss5SLfEzICSAD8LKl7cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMawFHPe;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C35606A689
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C35606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMawFHPe
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56074c14164so23079151cf.0
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 14:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063262; x=1798668062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
        b=tMawFHPeoe277Fmfa8rgNfYgWENGvtbEbbJuflWDq78qaGb/7zxn65EVAkU9+xA8bp
         2WP69S8vMA7vw/y3WTRgKf+rrBvn4oZzZHD7iRjZ5ybvFUga6SLLNREf+7OytR9bedpU
         ydGQ5hIhTSMFbKb4M93mySiOsG31E9VGLZH8fwGD5blWLnKs9JES2ExAsOfJLmBbOywW
         Jnct1pnKaLyrwBJuc1ryCkkPDPSemxT9njjUN1DQHQemxb/Klt0JIwDoFyZeTLSiUZR4
         Z94CAV0HPaHzWSEiH7SdEi45dVgVrMju1Bi5hSsLFeS0RnwpFPi1IvYGDAFc0TXo1rqs
         f9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063262; x=1798668062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
        b=Cfw/lyrJLZzntJiiEDTjKTZqhnZ0dFbw8WcJEQ9y6vJYwwPSoe+Gd4OxQEkcLEHz3t
         fHOwRLdgZB+fh7yNXByuJvbCbflmREBvByP8gSK8pdM45u6sE+8IHxzCw+lCJ1Faaass
         dr/8PxHVmI9MmcYbmTMxhJ4X278i9mna1PoY4NyZQI4xD+Rdh86A18gt6oWTaQv7eFbF
         N+kFqJYeiOEaSagiYSzf5DvQtzWxgZhsWes9yDGqqQPq7rAeoTcHcQvD1X3KENjIqg7J
         2KExSI+OTrU7cLewT1YzbQPihNHyA+EjRYy0AU7TmdTg2F2YH6z6XHt7P3YgPs3nl48M
         1a8A==
X-Forwarded-Encrypted: i=1; AL+hErGWO55bU8GXxPsJsNwjTIySNGeRuMfOsAgTMmEj/5/Ld+WrwsKT8qwRIDHIuZTHb5oziFl5fb5N72U2r6hL6zM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOFpqSbYYjGyAcwmPti1B1gGeQLkK0LGr+4cTdEBtnobFJHhMD
	jPj06Vwu4zlecXfAhWAe3jfC00oFSDN5mElo2YD7fh8ZGMA+aKRJmikZ
X-Gm-Gg: AZFdTZeTHuHP9TpCnuNf2DK7BM5Z6xqtOx3pbadOxtKtKN1mqT74y3bmbbW1lKBMStk
	UzchkbwreYwgjE8esMl+MfBgJBRI0tKr7uUluYdMxuEHImNuemXoAjQwun7RWMa6AJbzKw+LBU6
	WmZwhdU7SwTLgB2yK2QjG/B5EhhT6HGJACj5xcdO52ZIzGx8fDz+0kvHyeGjb/jD0rkyXzlcUxa
	VY2u20DmAGhLMn7Eh7QAahlKDvHkJVioP34Q73AT1mcpAHC2VMhCS+eLYzrQ5yAgSI3/1P2fkyM
	ShlfOpSk1HtuTRSO2oQwjy/RC6pLg+na5i7Bo7EryM6iHG592C+mbAOEYssQ4fWq7uyOoqTOqsR
	RbAvx6gB3iEFrXq+WsDEaghpoXhFukfSE5q9ubfZQDY9g15rIwgFH1gPXFFC4Mya1g0cd2+T+VT
	gOrZ1b8l4LP/IFp2KxSFM68cGdEss/HgPffLCz0KDlzR4Vy2Y8de2U8LGZj2+EC+6IVlmT7cIF9
	CvttOSAaI/YiF41BN+odOMg5XEu8iY8Hjhqx+scKzkssRWk8jS3Hzelu5Lv2NB6vfY5YWuKpilj
	U8FM1rCImcCXKd2OAZ5kQvGxvtvmj0XKcL9Xby3h1nV+ZLpvSznJqgEvtxOc7v8tfbX1HiZBq7Q
	tjl+Zz59DM6SfRLz6RQa66q/m4g==
X-Received: by 2002:a05:622a:1ba7:b0:55e:8a0f:8fbe with SMTP id d75a77b69052e-5608f472fcbmr127256431cf.41.1798063262505;
        Wed, 23 Dec 2026 14:01:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63ccb4sm128665921cf.6.2026.12.23.14.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Thu, 24 Dec 2026 01:00:53 +0300
Message-ID: <20261223220056.58-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
check_emulate_instruction()"), which made vmx_check_emulate_instruction()
return X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while
the CPU is delivering an event and the emulation type includes
EMULTYPE_PF, and removed the EPT misconfig special case from
__vmx_handle_exit().  If an EPT misconfig occurs on an IDT access while
vectoring an exception, KVM re-enters the guest with the event still
pending, immediately takes the same EPT misconfig exit, and loops in
KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig(): report
the event vectoring error with kvm_prepare_event_vectoring_exit() using
the fault GPA and return 0.  Keep returning 1 for other non-zero results.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..edf3239d2dc7 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6008,16 +6008,21 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
-	gpa_t gpa;
+	gpa_t gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
+	int r;
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	} else if (r) {
 		return 1;
+	}
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
-- 
2.43.0

