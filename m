Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807442;
	b=vs26nDpnp4keZWAOskRzvIO7WNIDe7sxQYWT4FQo1DX8wtVBFp6mqRcYjy5YD20FPHGc
	 V6eO/1/vLQJxNBwMf2Sfv89VhX6WQSlgXNqjf7vTls2LpPc8KFN+5YxTLR2pp1FNJMplc
	 jEx//wOfqPIyYfhaeVexv/LFYAJX1XmRYNbStagI8ZJiThmqq80zHTRoeFoU9Vk2QGPEc
	 f2ocwcAt3xvPX52UygrU9ladYG/f0RJmEFPs9tdBeTnajyInZqn05MCpB0DzmALCNjysQ
	 xlA5uDBLLCSqRij7DygYRa2xPXKANmiazsTtnnDdog1RRnU6NxhRnMkZD2fib2GCI4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
	b=lEYkKKZSbAIkD6xeEIwh409vNPr0P5Tjuw5Ffh77EPJgPEXFQIt42Yvcx6SXpmkMt9A1
	 0UvB/aM8Yl+6naFfyYtB5UGzlqS/5vi6aMoKPb7XLzqwHVWi4Ls6h95X5+c4QSv/s6Q9j
	 CCsrjBsOmlPvkjzJrPTcQ2T8xhf8un8Pb9C0PNqPGjk/4NV5aWk3qFZESwAIQ4lNwleHI
	 dd1wvSYePo6vEBBaiLREqiuawiHd6xLSqS7jC+ATuXKcb4HBayoPnMS6+w3XVH72CvbCk
	 8CCVCMbXQZYGdLg9EeXoaBKaZlFvgUxG/8euYI/rDjssemvnu5ShfsN7KCGaIirAfMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKHwZTah;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C74606A338
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C74606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKHwZTah
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b589050416so918609c88.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 01:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807441; x=1797412241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
        b=bKHwZTahFrHnfj7P8quAZM6+oaF1szzDb0Ir5XyDAgYkdjOHewTFIR+kZWdmTkwHtu
         JFL49p6UbALB/qDaEn6yDfuRc9N9/n0EeObnb+3hpeIG7v3nEpaBDZgRMPVTx82CKECN
         x4c7M6Zw4F1WalGQjJhrplLPRnhGh+LRGzv7ZW6/33A105ItU0rsnc3NP8ShWV2OIDuP
         DHw4iqDNSiLd3QFwQCirP2s5L9mJdmNex6N/+lwKqbqxR9IppOkrWfm8UGg3087Sdcou
         cVbQRfENgl0HbNFT4AAzmXDB8fnQDnULaMC6bZ/EgdTZfVGK2bOtXvFwPnR0krE96KrV
         18+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807441; x=1797412241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwfcKQFin/VhltRcs3kfeDWRDLqPq9SPAFQGE1xx+84=;
        b=z7y/3EmjW/zObm4UInI7vjZp2j3u41HRYYgwgpUbHU9ShhZqAVcQeepXkeNqKI0lcA
         QELnzC2+tvMOFStYdqRCS0/8d7/2/c2FcoerbnPgzOAD5+A8Rx6UUf4lGoDMMEJVClOK
         hoR++oTFCf+UfIMU35Lr3ueyLYXkZWN1/xoZzOVCIdqNWn9SrWN+wFntNzd96dyR+otU
         mHw2dfaIKLkTBGK8/9272fDpi9w5QCPlqQHgzMRpv84TvfYXAEFCFWGTAFQzbzxGQtf/
         XhtV9TKt+4ibbxyed7mpuSWlKXOcFtcn902q+VCjycHb7VTd2lxhCwb2NfCP8mjwrZOB
         iLTw==
X-Forwarded-Encrypted: i=1; AL+hErHQs4yxkd09xJkbQibvqUKlgDWzHP/b5ed4aP1ZH5G6ddRL1ROqr3PVMPmbR8tGY7VwG1kF6+3TsuNcHbPfBrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUvfKxuTzAGDboNp+HXIerxa5NgOJYNltMiILSh1HB9bTUd54w
	Cn/z9PEhXVqneVzByYDNI1Mq6YT3sHpGWeZa65HgBZ/c1sILrxpKaamV
X-Gm-Gg: AZFdTZe8KdbS2gGJjZgXsIpvIFgQqg2y8IvegqMTN0ax1kynBSfPoOCAFNz5Ocf2mR0
	ZCBnMm7MQB/u5WIWHo72TguCm4KqRdV0OOVpy9adf/J+ePhklTgMG/aw0OZjVx0HS/FKkLLzxiM
	sDTcfmaR94QFe8B7CSQrupVXigqv2sarItG0WZGefCIpaE3twy2yzjbu/kzTPg4WcQ51kgk3gcT
	5OI3Yx2UkdyjQNNuNBZQhsftDgB71ICkkkRzcqfLyETrjJ0YBvjwzWVtozsvPGsDRU8yYsTzW0b
	PKi31ZA9sY0jP1JZOtqMNYjNIjI5jGfN2aUDHfwWUHAiZC45CXflEUh1pPERbV7EQub78rNOYUf
	M4xo6KoahhpoKb1MthIQf1mn0YS08nTk+WgWBIPlWevCbSQMPjua3josIHRtAc2hcepxKx3dMj5
	o1EqazjCKtpZ1W7orVtLc0tYQ8yDkCBIKMSpk67klJ2S0LTROOQxe9/IKB70assgKLD+G5I8Urf
	2m+oJ/AHwwPsGeISssoHI+222vEDs1p33pe2YOxqbTIfxDr+1vQeS0iYJqYkj4zA4BXFev3jePB
	OaydxWBX1bxsAdzshNEyn+sYcH9fHEyQV5HYVXCp8Q==
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389bc40a3bamr2244018eec.41.1796807441060;
        Wed, 09 Dec 2026 01:10:41 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm5755873eec.24.2026.12.09.01.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:10:40 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] KVM: selftests: Close /dev/sev when an SEV VM is released
Date: Wed,  9 Dec 2026 14:38:57 +0530
Message-ID: <20261209090859.205245-2-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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

Add an x86 kvm_arch_vm_release() that closes it.
kvm_init_vm_address_properties() sets vm->arch.sev_fd to -1 before
/dev/sev is opened, so only close a valid descriptor.

kvm_vm_restart() does not reopen /dev/sev, so SEV commands that take the
descriptor will not work on a VM that is restarted after a release. No
test restarts an SEV VM.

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


