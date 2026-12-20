Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778101;
	b=a4LzMVnhT8ubk4AFQHAKQSzJVxLcxlvbZ0Xgm4Csz4lGHTa+m68+vRVF/0zHDG1eoeDU
	 ofyujNqoMnH8fiL5JW4Y0nzUmKnSeWudrQ9Klc8SZBxOS1rJHDiqqvs9aEkgtXHyAVM/b
	 yoTU4BizU1ICrWHn0IzmVlKk5TcQsehH800h0j8Kt7AwujVe9GwgUyEtdD6ZpRCmNd3N2
	 hV1m8ZKxD4v34IJtEbOINVVygGc7KINeRZbjqp73GaNXmq1yWxJfNoAmr1kv0dGYRtsi5
	 yoLxAvDfG4wiw9OwgcCzunBX8Aeh5FTqhzTS6PotG4etTGcL/dvavtPRLuMXlr+pj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
	b=fX4iVTAFxjziupMXsbtAVxH81dhjaz97o4oT2sgPkSye70gTnV/RA94sduArd4dDabA2
	 1VOEycQE5sKPyfloS/3o7yy3chR51Onwv8pAdQz/mHy0sVcF2lp0MWvMNIQI4yOl8wb5Z
	 gv7z5M3e/NG/y5XGXCKTHBMx9w2+it/7XMONwmCVLznlYJ5RHChokXiZzxpPsygvXMMPh
	 gckbypPL0NKwYnFq9QAMVv/PqE92mIS9NrowkhaomrpYTvcteCt+ixMel4+GxNDbsjdgY
	 Z/+I17/KRcrPIoCPgeGJANQks3vDl3IlXN2YLGHfpVMjlg5LkP7vdiNOM6uufER9uUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCIWC6kE;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7006F606A332
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 14:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7006F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCIWC6kE
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952643d2dffso139526485a.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 06:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778100; x=1798382900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
        b=NCIWC6kEqlV6Vw9kZh7dCi2z6MfnyyXYcZ4vtcFWtmXjpnmwpvGYi7F97Prt+EAoju
         IYFuPIKXh0wP6vrPYyMl76iKXQpb0s65zuZH1M/Mf/hfZNGTvRwTAbrj1x81q76xdrfK
         eOXcbvckzCgT/MgRULNI0KLCywdkKqaqWqhOVvKPio3KN/+ki5CtDkmaZwuqsitiRtSd
         9ZPYqPLl25lNJn3Ei4Z3tqGqL8edGNADPm4Mm4B1l/CSTNSCJrsIX96VZGpM4k1VV41g
         D7+YoyWR90N2WPu0joIRn5ZQvz6KB1WO9k0ot4p7biyIvS/MuhiqPhxci7FqpyMU/tA+
         9Fbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778100; x=1798382900;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9rKLmjFwAWjO4gWOSxOjjv8Oz38XIiX/VL+pQ7jCtI=;
        b=GhVhieUBF0ReV+PC8736IXzYu/7UxuFuBPY3EjC6+g+vX1w/+T8glQ6c11r7y68/g5
         e5FybBobosjvzGQoKA4Fz2wHdlFPwSwrpqjCWaz71vrRNmBkTgf2Ai0/fimdHOqAGZt3
         qHLfy5joJw9XL9PCTlsRckkn/pj7pt5RN09UVpaXmHgNQVWkokWplfV34opoKpSptH0M
         HCzpavgp+HbVuH8GGOeLhAldXxw4lPVgVHgmEhm6e89Qc8zT6AxkHSX065/2/y3fOshB
         w9ZABbBItPW34yg/SONlzQH1Ko9OwZ/SABZpY2+78S7b8mhT7Noj1SyRCjI4DrDoA4Zc
         J3rw==
X-Forwarded-Encrypted: i=1; AL+hErHXCNndSFq9z3gxhCo7TfBfYqjyu0XZFPUjJe+i5wD/tqYEAPr2ysc/XLIWDuvM26V6KcI7XyrsymCemiR9NQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnNEhi50wPGtvizSSMKckQmWzCQnm2lcYS1ck0wDUoYfsIHDA6
	AWsP9O+YrivwcUsrFV3W+Q+m4GDESQ2ZWjoJO0+aNDqxhJkPiUaMCMPGhdePnRVkULM=
X-Gm-Gg: AZFdTZdJB0Ws9UZG/hCs5RNw1f5iN2GtTkqan02Kh9Mla6Z/j+33hefk0ExRJ0VBnhb
	qdK29XIvN7DJ++CJRCUJiOxx2ALG8wBzu9x/sBUeDZxuiMATGiyUHpJ8rLBYdCYZNTAhxDVByCn
	NAyPsk5QIvolMTh6zmeS0n6AW3cMwxBdaS09jfZQsBv11B8hRCoZi0HBJLks8yor4ehGUjv7sXi
	3LZWDDTuV20PSLdaZENqs0PMCOigyl+5EA5vCFdnU7pzipS0IxgnAdCBaOB8vrs+i9A21aEGg5X
	4AjbBKm+J3etPM6QuX4tmjDHee1QS1egRAiv2nPVPYgmeYWN4cKAzPQfVuOw3fR8U7GRm3OVA5Y
	owZAsqGSgJ+CIjUQIFQIuwCfd2SIa4aoT4GuFfVb9ts88k39aFlviB/5P6uF2QE60c6lHvbuimK
	mv+GY51mL2Rh1VupOzuWb1EL+ichvCXwijLhK0UYjF46u/g7zOCHX4A4S6qZdpZpxBWEknvrsmH
	/xt7J9yxDHCfUVdNgivEa5SQLy3MjHxHFV0LF9p1N5ut90HzlHJ8qHzL/IPNxy+rabOR+KFPYtz
	1lB4frAaLjDn5v+eWlDXgSjsEX7PzJTUhuxckzm+F7HN+7rNPaDkoVe1otPK0pBc4nqV9TfKEzf
	q3FakG0uhKO7ivTM5M4wOCmIkGg==
X-Received: by 2002:a05:620a:a986:10b0:94c:9f66:c9de with SMTP id af79cd13be357-9520c22d641mr494430385a.73.1797778100355;
        Sun, 20 Dec 2026 06:48:20 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfee9c40sm356159685a.34.2026.12.20.06.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:48:20 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH 0/4] KVM: Report event vectoring errors on EPT misconfig/NPF
Date: Sun, 20 Dec 2026 17:48:13 +0300
Message-ID: <20261220144818.1169-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The report at=0D
https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25F=
fHYBvVmVf6pw@mail.gmail.com/=0D
shows that a guest can make KVM_RUN loop forever when an EPT misconfig=0D
occurs while the CPU is delivering an event (e.g., the IDT lives in an=0D
MMIO page).  handle_ept_misconfig() treats any non-zero return from=0D
vmx_check_emulate_instruction() as handled and returns 1, including=0D
X86EMUL_UNHANDLEABLE_VECTORING added by 47ef3ef843c0, so KVM re-enters the=
=0D
guest with the same event pending and takes the same exit again.=0D
=0D
Scope and validation:=0D
- Patch 1 (VMX): runtime-reproduced and fixed on an Intel i7-8700K host=0D
  under QEMU/KVM, running the selftest in L1 against its /dev/kvm.=0D
- Patch 2 (SVM NPF): the same enum-as-boolean misuse in npf_interception()=
=0D
  after 01cde4eaaecaf wired up its fast-MMIO path.  Code inspection and=0D
  compile-tested with CONFIG_KVM_AMD=3Dy; not runtime-tested.=0D
- Patch 3 (SVM): fix the vectoring predicate to test=0D
  SVM_EXITINTINFO_VALID instead of SVM_EXITINTINFO_TYPE_MASK (type-zero=0D
  external interrupts).  Compile-tested only; not separately exercised by=0D
  this #UD selftest.=0D
- Patch 4 (selftest): exercises the same guest on both vendors where=0D
  supported, using a five-second timeout per KVM_RUN.=0D
=0D
I don't have access to an AMD host, so independent SVM runtime testing=0D
would be appreciated.=0D
=0D
Fixes and dependencies:=0D
- Patch 1: Fixes 47ef3ef843c0 (added X86EMUL_UNHANDLEABLE_VECTORING to the=
=0D
  pre-existing handle_ept_misconfig() pre-check).=0D
- Patch 2: Fixes 01cde4eaaecaf (v7.0 fast-MMIO caller; before it=0D
  npf_interception() did not call svm_check_emulate_instruction()).=0D
- Patch 3: Fixes 7bd7ff99110a (v6.14 TYPE_MASK predicate).=0D
Patches 2 and 3 both touch the SVM fast-MMIO path and should be taken=0D
together (patch 2 first) on stable trees that carry 01cde4eaaecaf.=0D
=0D
Tested on base d36794e01533 with KVM and KVM_INTEL built-in, booted under=0D
QEMU/KVM on an Intel i7-8700K host; the fixed build also compiled with=0D
CONFIG_KVM_AMD=3Dy.  For the VMX selftest:=0D
- unpatched kernel: KVM_RUN timed out during EPT misconfig/NPF run=0D
  (looping until interrupted), PROBE_RC=3D1=0D
- patched kernel: KVM_EXIT_INTERNAL_ERROR suberror=3D3 ndata=3D5=0D
  data[1]=3D0x31 data[3]=3D0x700000060, EPT_MISCONFIG_VECTORING_RESULT=3DPA=
SS,=0D
  PROBE_RC=3D0=0D
=0D
Nikolai Dokutovich (4):=0D
  KVM: VMX: Report event vectoring error on EPT misconfig=0D
  KVM: SVM: Report event vectoring error on NPF=0D
  KVM: SVM: Check EXITINT_INFO valid bit when deciding if vectoring=0D
  KVM: selftests: Test EPT misconfig/NPF during event vectoring=0D
=0D
 arch/x86/kvm/svm/svm.c                        |  10 +-=0D
 arch/x86/kvm/vmx/vmx.c                        |  11 +-=0D
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +=0D
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 170 ++++++++++++++++++=0D
 4 files changed, 188 insertions(+), 4 deletions(-)=0D
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring=
_test.c=0D
=0D
-- =0D
2.43.0=0D
=0D
