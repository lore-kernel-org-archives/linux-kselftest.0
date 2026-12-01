Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116009;
	b=iPeMvl25PMZiUIegCnJ5wlG86/kFVI5zhx2BqzKVXdb9c6COtC+6H4IztfpHcx1sMmEq
	 gQUUIzAFMT38z2QxP0el7B5TDbBNdTGddaOQA3lRgSFkeYKsPur4So0P1FDKAJIKn+p2y
	 xQXWwmbd3Ezu7261Q88nEJ9WVzoNhC5Dx5MpSsJO267bA70T11/qoNRVGO3DMbFqSJsUr
	 BDN9wViiK2nFj3Whi3v81K8BpHYJ4trb7iTdluaO4jFcCVgo4vh00w0FiHlzCSBUiAhv8
	 K+Cayvf3XLdONkqWbEmVGICSNQQt9nvjN/ua/B8INH5Gr4PUKSdWcwthGsv1C2XIm7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
	b=sRd4CEaFFIfuvm9J4HW93klWEh4QDjrXhIzl60KqgYSwtcPv8FxPdKCtcTmkafkUkqsN
	 dOMxT18mDQGxTNSth2z/1M3qyqbEB9AV/erV9LVxSjAs/zQ6tO8P8lokCevUX16FAVYDI
	 h4lFdW1Y3m365GOjWZurNk3XTM6fXRV+fcHZxnlDIHWcG5ImHzFWnenf9ODgFZf5rMfww
	 S/R5WH+gui0HLzrGoS/UgdcFQ32pJ+pR6KIKN88ARSioX17YgW081GPSD8Z4JNSfDn1Em
	 Ns5WbnMF5nrVsBrovB8+LBuldpVBDjtBDSsuDX/mGnZI4lQb8OXWnfC9VLy0yaOiTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFm4jGFe;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D66606A327
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 09:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D66606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yFm4jGFe
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so17533735c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 01:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116008; x=1796720808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
        b=yFm4jGFeKna8DjGfEFJB//jGyjpHN5gSpL4jy2UJ61cKhRSxSeIbPobQSxDQv2b5bK
         yQGzCntROw5b4r5wurNr4oTq9KOJCcNbyYTUT/kRVBcM1kg+mV0hkS3TxoGsNzsbXFCz
         Yc1I8A5MG1+0i4iyAScvkB0oFXcvRxhFRJW4ac+K3PWFipp/2Psuo5VDa3FyM5iwB6+o
         PETBrbeNvFu47QT7BZkyC5sWK0QKelm4Q8+He9qSBcRQOGhmxU/A8Z/ZsowU8EmdDRtp
         uozNgrn7ULmEncsVRoO0B+EOK8H5euH1zCZIXjpqo3jzuCCj36qOZltmWSIy/X+PQ82W
         Faqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116008; x=1796720808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uM892ULXkUQKbUkajascDqEdr6zJEyweK8pVyRNqRSc=;
        b=WPSv7Oq1b4ILZVAojNNNldhBooNh/G5C6oIE9lkDY/otMITE703qyqfHJUcBh25364
         7Al30QppfuYpnfOWiTGiaLc0XxJdv/tlMEfDx6EJXTvGCiMn+eUB3w4jSC/16M9kQouT
         fa0PsG2jwZLsvqIUlqFGOPKAhMGAr+f2s626NiZxR+IlEsm215KZqxApsZ0Kt4+CvyN1
         xB5Th31u7EjinADCR29en9a0kqvQmpL4NKhRaGM2JqZ4Hp36Qdf6sAMpPRqLsSUVV5+E
         S7mlKvnP4dDdwmptk+hxxuZC/eXKvImRVKimT3GTF0VxfB4Rgd02J9NtZrn+cL4e5URr
         fRVg==
X-Forwarded-Encrypted: i=1; AL+hErEQeIoCwq0+D3k8eo4qrQzgXpPa0O4qMTpV8BDS+1s1BzlUGjpxX3J9eiiVQcFxVzNtgaC5jQOLke7SgFdS9Hg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rFODt8QBCIJzuvdNW/zsIQFIjpRQzTNSYoYhv0mGG2Mdd8t4n
	hhTcl/CGdNkETA/a8S5X63Mj8j7NlR669UmC8Ne/uvdkJST3NfCWvbmt
X-Gm-Gg: AZFdTZeZ4vyp64aM769S7VGw4l8DablxW4qpe2B3PG9dqHyt/pcYlzfkBWMI/z1PFxI
	a4jB3BWprOzi96bC8J38vLz6Idw8NEc3QLKXfmzizAoWakeH3cZ/R6QFdvFBWQ+4cOnKrkLwRYs
	omyRBGXyG3X+JGNYz2pI6BIVXVStboGU0IlLBpEle38DWbi0gzuT6YQjDF3yAg7wG0nDNEoR+5Z
	YChThd2K/BarkppVLB30DRcG9/XyVwa/MXizsZPfskv72a4yyF3yXjgSUfwdNb1VrOKcyVa5ZLu
	LhWKuYyqd37MWn+HfmCECjbqdGghNlXN+en/Tc1IIdx8nMfJyUZNjadyJVzkqvQdPplxb2upZwt
	V/z+iPZXbbgtTovD1DNeJDKOnpXtxIwUdJ6eTH4/sbMZKGvVJiRqEDJL+MBFa1NvsLpcFLM8jpS
	D3nRnK9VU09BObOAC2F3pCDoypUXtFDXevrwK1B9rUosc3oYtDoO81DiN9CdNehS7tQhG0vlwu5
	POPM7QxG9H6noGl4rnIcJoS2QLtUVXgupezgfiDgn8O5hfV+q1lzsiruxE6j6cshucoTJWw+fZl
	d52PXl8qcA7dnDVEI4vmx0lyvzpwuypcLtAZevj9DQ==
X-Received: by 2002:a05:701b:2319:b0:14a:5284:1bf5 with SMTP id a92af1059eb24-1b55686d5a5mr30828220c88.13.1796116008016;
        Tue, 01 Dec 2026 01:06:48 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm81273733c88.3.2026.12.01.01.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:06:47 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] KVM: selftests: Close /dev/sev when an SEV VM is released
Date: Tue,  1 Dec 2026 14:36:30 +0530
Message-ID: <20261201090632.2482795-2-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201090632.2482795-1-gokul02k@gmail.com>
References: <20261201090632.2482795-1-gokul02k@gmail.com>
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

Every SEV VM opens /dev/sev and stores the descriptor in
vm->arch.sev_fd: kvm_init_vm_address_properties() does it for the SEV VM
types, and sev_vm_init() and sev_es_vm_init() for SEV VMs of the default
type. Nothing ever closes it. kvm_vm_release() does call
kvm_arch_vm_release(), however x86 never provided one: the __weak stub in
lib/kvm_util.c is empty, and arm64 is currently the only architecture
that overrides it, to close its GIC fd.

The descriptor therefore stays open for the lifetime of the process, so a
test that creates and frees SEV VMs in a loop accumulates one per VM.

Add an x86 kvm_arch_vm_release() that closes it, mirroring arm64.
vm->arch.sev_fd is -1 unless one was opened, so guard on that.

Fixes: ae20eef5323c ("KVM: selftests: Add library for creating and interacting with SEV guests")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/lib/x86/processor.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kvm/lib/x86/processor.c b/tools/testing/selftests/kvm/lib/x86/processor.c
index ee8a1715d844..b716c53b6721 100644
--- a/tools/testing/selftests/kvm/lib/x86/processor.c
+++ b/tools/testing/selftests/kvm/lib/x86/processor.c
@@ -1347,6 +1347,12 @@ void kvm_get_cpu_address_width(unsigned int *pa_bits, unsigned int *va_bits)
 	}
 }
 
+void kvm_arch_vm_release(struct kvm_vm *vm)
+{
+	if (vm->arch.sev_fd >= 0)
+		kvm_free_fd(vm->arch.sev_fd);
+}
+
 void kvm_init_vm_address_properties(struct kvm_vm *vm)
 {
 	u32 gpa_bits = kvm_cpu_property(X86_PROPERTY_GUEST_MAX_PHY_ADDR);
-- 
2.54.0


