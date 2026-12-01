Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116003;
	b=Mnsf54yFmnvNxHAO7tTv9Z8Az3bNX47vg41QgIN+Emunyg1y73KjfmMac5M2jWXkDtMj
	 26wAsirsEphISwyasdBl0ZP2XJZMN2SbO+2riA4qBTc5yEcm8DrUmZ8JUDjN8eiqD2Ifu
	 M7UNPn4bqLCaKYNSWBA+b5hd/J5a6gn9DS0srVteANNpFAkvO1+VG7fKn4kW+5qcSPEEE
	 jyInimgUHJEVtHKvnG2/uPCoUiZsfp7WV8mdCRlw7g3KH5p4sl3y9M31WRC3Nuj9VOOOu
	 V1Q+6Q9fzrfvOvljZwGuqsUQLnrvPVf+aQWQSYf5R/sWjkXPO+pDF8RwipDoam//NAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
	b=oaB8EpVeP7c1ST9gpOBvk6OFumOnY5GBQtl6vgTzbyhyJvZScX4B9VHPe7Y2VgiJr7TX
	 0AZj07uMAw3tbpmA1NM+qzuRLIawJCo+pt1MkiFW1LaNwwzwU/Sev4oZpWpcbfEQeRMlh
	 kRnGJrrpjKoZU2OE9w0Weuh6zdBdBYJ8FnvcSj9OmbRZGffYQb5nsiH7rcZGXD31685sy
	 tVgh+67l9HkJqawbx0cQsAQgORPEtVrJ/BQsP+O6NSXKG3LZNbxY/Iq3Eak+mtabuTEim
	 Mo/tL86LwtKyRKTOPwqTyndY/WHuFGb7yEFV2a2n/UVkGxjtMeHZmr8eaHt4cr5KpFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMHzxgDr;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F12606A31A
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 09:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iMHzxgDr
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c336eab8so8876134eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 01:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116002; x=1796720802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
        b=iMHzxgDrUkz2Cho3NaJojpf4pv+sF0TBiIWXIWgCOAF2qdtSevXG+vuNVs5xYU3y+q
         EN0jgkN3HGKyi82fNMS6LfSAfqTontloctmhG29vYAr8Vnga0Yx6XyeBHrX1W80HXa4P
         j96zUPku9UTv2gu96TFXZ60HDJfTP6Ua3q4rv5EOSeqGz1PuoMmFy28Phfr865p5THjO
         A4736anAKezPELP/ygzVIYXOpHUXh5aiD7SXilCLUdQwsy+e7hpXleqQTV8MmXsEX125
         N0Ex+z9jgNYM9kUPm4UqJaamTWGLeYYZnyYtijW2tSpNIh206eGIdABJ2oTm2EdAR09D
         98CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116002; x=1796720802;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gd474KIc5BbpgIP1z2jc2Z9+wmYBfJXVqRIvlnqo7tM=;
        b=XheKNuwJIZoNjLBNDw+dQOCSqoEAQbUjqBga4suO9FEHDAtC+kqHDnY1+hRv3KqOjN
         yzgmCxQexcDp2gKCQNFZJ5kxaytv/DfaURNNyJTCW1UHrhlj1bmPn1j2nlXV5FQ+KA2e
         up7vU4FZwkdlCW4wEfDEgNVdKYL1wew3IiRH3QmzY5iVB9DtdcWvOBeYKWMShhh7nOaF
         KVLurM2AUSd8J4KuZ/PAPQ1VHEYwXyc56qUrg4zVY9iu/MZ0cTanoJI6PrGyFCOKQzn5
         6kmvXq6NLBSGfCmQj2k1JFD7331j+oShf1je8SLe+sd34VV7dTCsLA3qnIjrLaYovP3z
         pVXw==
X-Forwarded-Encrypted: i=1; AL+hErGCtvUqRvecvsV+cMDCPpKysE8cUfs3hfE6ZEs7CiUeXGi9cI+hdOYuzqm/wNSv0p6iQgpyUUp4OF9mk3aBOJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7b0JIDyLSU9/WIZevLUOGtrtSiV60r8IP/XmXxgzjY6+F1YU8
	N/nndEHWVDhyiluQvYRGHYPVMEGhKX+IMAovePdaZt4M0+NS6RbEyZ8k
X-Gm-Gg: AZFdTZcPjN1P8hU8xpqjAu3U8Ffyrp51Pk16OPZ6tU/S6A+Q+NjrolTsqCBLudpKMWS
	47L/BaY5U0Qz8jQvPnqI5wHjhoEvHluxoV3X2y0LyYblj4qnbBDEZzN+B/++uke4N35tdNC1Byg
	0kN1aTXKGESbzDzIVP18n2+y4zrR20yLHB2ozin/uUxKWHRmkJPwn+LedB9zG6Mhx6/HqdCC4oh
	6v+9ramnf8eQJ3jvl1mwX7phoDwPJ2C4dYffLTtTyEWxwCOTn3jQvJEsGdG+2ysjq5XQKHVZK2M
	NoDSi4cpRkXRD0FlN2/B69nO8+BEoxvH851SmmqXDhzfGc+6jka578Ab4bRN5uTA6gVzsiucT4I
	gNEL5x3ofUZ6cc9fEFGFLcA272wp9WNtGU80zTO2AKX2Gwy7u2hjE2MIsP+UJZM6EUw/SSqI6OM
	IqUtj0DadP40ruvNXhdwXbCQ6yWMz657QfCxxA6vdDyeVaq6d3K5BpHy6XhmSACRNgt4e+sSZUc
	qijyWy62yb5O0HOvQ9Dhqdg5TV8xeg+WyQHWl9nTt20IymxxHyeNUTBGLMzYA4MP8BNlXLGnp11
	a0vAxp5dA1e6yjgYkavYcVNo/Ah+gL+fNZ29W2NKRGU=
X-Received: by 2002:a05:701b:4213:10b0:185:6c8c:d860 with SMTP id a92af1059eb24-1b5568aac8emr34877200c88.5.1796116001570;
        Tue, 01 Dec 2026 01:06:41 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm81253704c88.15.2026.12.01.01.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:06:41 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] KVM: selftests: Fix three leaked resources
Date: Tue,  1 Dec 2026 14:36:29 +0530
Message-ID: <20261201090632.2482795-1-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Three resource leaks found while auditing the selftests, all on paths
that run normally rather than on error paths.

Patches 1 and 2 are both /dev/sev descriptors. The first is the one that
matters: every SEV VM opens /dev/sev into vm->arch.sev_fd and nothing
ever closes it, because x86 never provided a kvm_arch_vm_release(). arm64 is the only architecture
that overrides that hook today. The second is sev_init2_tests.c opening
the device once per KVM_SEV_INIT2 ioctl and keeping none of them.

Patch 3 is unrelated to SEV: kvm_binary_stats_test.c loses the id string
when the kernel reports no stats descriptors.

Compile-tested and run on an AMD host without SEV, so patches 1 and 2
are compile-tested only - the paths they touch need an SEV-capable
machine. kvm_binary_stats_test passes 4/4 before and after patch 3. Nine
x86 selftests were run with and without patch 1, which touches the
library every x86 test links, and gave identical results:
set_memory_region_test and x86/state_test fail both ways, as this host's
kernel is older than the tree, and x86/kvm_clock_test skips.

Gokul K (3):
  KVM: selftests: Close /dev/sev when an SEV VM is released
  KVM: selftests: Close the SEV fd opened for each KVM_SEV_INIT2 ioctl
  KVM: selftests: Free the stats id string when no stats are defined

 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 1 +
 tools/testing/selftests/kvm/lib/x86/processor.c     | 6 ++++++
 tools/testing/selftests/kvm/x86/sev_init2_tests.c   | 5 ++++-
 3 files changed, 11 insertions(+), 1 deletion(-)

-- 
2.51.0


