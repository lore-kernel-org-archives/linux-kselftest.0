Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364766;
	b=mXSQIYKy/sgaqi9SCRS0JXKxtuFczKXcxtr034Y2OctOpsJ7VZpkRuytHFgLBTDdcYan
	 45YSBOfSiLT2cWNV3D+RLDpeHClvFlJ0n2F52g4KXLhT9IwVDhgCCxR4bolwPtRXt0Rkl
	 eUJql3sayqf/VFNeu74J/VB/fUcJtGfUlMLxteg/GWQ3ZkKIA+95LTSPNlH8uT7aMdyGV
	 56YA7BG7LFK4uEj7r/085oByScc3eF/pCeHGZx99ewOxLfoQ7oJsopDx4zXPSU8ZNP6bG
	 BNjieNkODCBrT3AFoUQWQLxk0SZWCzdw/o8v42p8gDSl5Di17kVjjh6CJyrUuChTNPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364766;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GkHnrUKXbtMD2T/l24QiGP2EZyENJNLIw9o5ZnU3sTI=;
	b=Vh/tei2RGCWkQB/EYczOUKX6dzSWn0ZL1w+i+NDfXTPdqFvls2+38/kmTfMCk7MKDyQy
	 vlDcj4LSlk9QH6Ye2nKvmTLzt443ecEs0GeC2HZ9KlHUBgy9ue1IoBqDPkV3ZeN702lMW
	 KezVVU6fIsefvLE7oBRBTt8Ks4eKRCNNOwU5Veny3IlJcqq098BmotCaAntTeT0ni5Wv0
	 jvVTah8kpBI6uHFD32c7cAoHCeuIiXUDzBgzStuXNfPlNXuzOL1dd0sse9alsqe7Yme9n
	 l0BGlC8NQok2UoWoguuqn85ZEMEHhKSFRV9iaZr49n7ZvNAjKT7INVWW0qL6jW5PjTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rbeysta8;
	arc=none smtp.remote-ip=91.218.175.57
Received: from mta0.migadu.com (out-57.mta0.migadu.com [91.218.175.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848B6606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rbeysta8
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BX+nHrAvB1EFiKBwbvc9u1ivUSKtHS5lcKlDysbhEZQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797364762; v=1; x=1797969562;
 b=rbeysta8cCMF1C9kVuUpMKu1PuuxIotvMEcJ1DTI1NLnPU6h2NSTGZ1wuLLvZGYPAU22g+EX
 SYAZCyFzTYK4lN2T9ZP2Wb5PR3zsrUVzZMb7jOGNXHvHYa0W9xEzkW/p7ay/yBaHUHQ4d1rRZnm
 VUkuAXj7KtdznEuXRSkjwua8=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e945475a1753e408;
	Tue, 15 Dec 2026 19:59:22 +0000
X-Mizu-Trace-ID: e945475a1753e408
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Mark Brown <broonie@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v2 08/11] kselftest/arm64: Add a very simple VMM for use in fp-stress
Date: Tue, 15 Dec 2026 19:59:21 +0000
Message-ID: <20261215195921.1188347-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105-arm64-fp-stress-kvm-v2-8-81a5172468f0@kernel.org>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org> <20261105-arm64-fp-stress-kvm-v2-8-81a5172468f0@kernel.org>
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

Hi Mark,

On Thu, 05 Nov 2026 14:01:21 +0000, Mark Brown <broonie@kernel.org> wrote:
[...]
> diff --git a/tools/testing/selftests/arm64/fp/fp-stress-vmm.c b/tools/testing/selftests/arm64/fp/fp-stress-vmm.c
[...]
> +static void setup_vm(const char *path, struct kvm_run **run)
[...]
> +	if (ioctl(kvm_fd, KVM_GET_API_VERSION, 0) != KVM_API_VERSION)
> +		die("KVM API version mismatch");
> +
> +	vm_fd = ioctl(kvm_fd, KVM_CREATE_VM, 0);

Should this, and kvm_get_vcpu() in fp-stress.c (patch 11), pass the IPA
size from KVM_CAP_ARM_VM_IPA_SIZE in the VM type? Type 0 selects a
40-bit IPA space, and KVM_CREATE_VM fails with -EINVAL on a host that
supports less (unless KVM is in protected mode). fp-stress would then
report the FPSIMD guests as failed.

Cheers,
/fuad
