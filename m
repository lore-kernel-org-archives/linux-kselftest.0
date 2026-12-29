Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548889;
	b=y72aGPULQzQjgitHNPAuc6rlquFlLZ4BBjEtY8J6KfuLtd7jQefhWWFG+zQ0LaAHhF1N
	 THyc1OSa4bh+jC8cZOYJn7VTKUgdA8m8akDRd60cgebwJ/uc0006IO+PMuVBG7jMh4ItS
	 qDcqBqrSoFRLtDdE76h8octilPiXXR9I13R47CbQjYAnzSLEX4j/rQcVNhJp9ueLw2N+s
	 i6aO72w2xvFOpH92mtH4CNijB76y41S7hg1L7br1iJJyOMoIbSbIJZzRJzaP5L1/SV5cB
	 YxR1upNK4mt+qDSOI+3Qnh99rcLzFHFrsiWO9VO47e0DcHTMgUq3GC82BB4DQkzDOEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=;
	b=D6B9ZaknVxr2py4QeBKsVXhC7Tukpvh334nzdAAxcUiJASvfCX4BDzL7hkcFabxWY+6O
	 3Xs4z5KIx2XDpEI4ZNN0PdR7CymSZlyP3/mut15s7r+CdUY8QXSVv7sjwMIkflQB2oENm
	 0TDpON3e8hgIWZ/Sggpr1maedFl+5iQgUl1WaKDD4bK0OO2PBvlkFSwtExl//o1MqGNzt
	 ekyS3tGNAKQXSHzQbWSSsdTnf3oh3HRRGFZDvwIR0lIfRifcD8yJmfGXO0JiLKKIB+roL
	 eBCqO475BuNv4SUa0Crl/1KvLb0ihtgoL+Wg9lXdcDBeQ8Cp9837/fWc+ny//3RUfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nYE55+xI;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCD1606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 12:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nYE55+xI
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bdb38a4f5eso54408575e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 04:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548887; x=1799153687; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=;
        b=nYE55+xII5vRxRWnWjzo8bwbbM3Lfs7sZ3WIU1bmjrNPznI8YjnlAOSg5qgBlsR0+d
         LxwmfNsLeH2ay/u8vP1b2rDotjzZ7mBFA6cwIYgdOWaU2pXh4+TTq3zD6cIUFAQcqcgz
         c86YtpYH7wQhUlmfLVMRCljCGwz2LZTChxFIYy+p5d3GQ4y0wGftZiwtH7oAxeZ0fslE
         w4LLM72k79b+AUsgPW+6hzO8fc5+ANRQTfBB8JZVY9t62CoQoJC8LImcnTh/sRORvq1c
         rFcG/ikS8dM7SL6/6tzwOoxmYFChF+dV2g/uH3zsn+mjFliPpwrWE9+WQXc4oHbXprZb
         eb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548887; x=1799153687;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxBVR4PtF5GgO2/vT+GR9clXrohqqv0Bl5SVPDyx+2s=;
        b=vGWEu/nMVkjxA9Jm6wFg8OSANQiD1l4Dn4U8Oh7tuCtBn0wokVIO+xmYEE+1h2y6Di
         4BIBwR5wO5jpbTlySQ3TogFPTlWFb//VlemcICUs4H2imlTBg4O4vYnaJbWz5+QIhswN
         hHSt2YXciI6ENTH3kSsgztc270028roZLy9B48b3G3l+CoP2afGY45UjTsh4bctMFTA4
         VODDEIe85EDFvvTkme74U75ihwnI1ydV6e5nznaE2LNftNAilQHqmZ00ShxYh+6bp8XI
         /JvChzPKmW9U0qkaqgGfzT3gs/MvAdO4cVl+k2KyJ0BE8ICaemYfKEASufXQoNA+FwvD
         uLfQ==
X-Forwarded-Encrypted: i=1; AL+hErEjE7yCfjqTUS9IHAhE9VQ5mnZeR17kTUkXfIGFmL1pKK2UE247SMD0MtOGilX70qhxOsJyXkgH10lOco/ClsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRxxxHwnP/cpdt3dpyZUmA2gZY31os3F8qKXmsPk3cdHjcewRm
	KY/I1j8Eq8B8lnOnWa4SrObgFXkP0zpQqm7OQIYw0HP8lOuNC8vYo+tUWSpFa73qVhVeGoe+if9
	M4M0Z3q0G41iQzA==
X-Received: from wrvs8.prod.google.com ([2002:a5d:4ec8:0:b0:4ef:6c6f:22f])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr398408185e9.8.1798548886984;
 Tue, 29 Dec 2026 04:54:46 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:15 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229125417.3639792-1-smostafa@google.com>
Subject: [PATCH 0/2] KVM: arm64: vgic-v3: Fix missed irqfd resample notifications
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

Punit reports that level interrupt latency in VMs for VFIO-platform
has regressed after
1c3b3cadcd69 ("KVM: arm64: GICv3: Add SPI tracking to handle asymmetric deactivation")
due to the new deactivation logic.

To keep this short, patch#1 has the details and the fix.
Patch#2 adds a test for level interrupt resampling that would have
caught this issue.

With the test and without patch#1 it fails:

$ ./vgic_irq -l 1 -e 0
==== Test Assertion Failure ====
  arm64/vgic_irq.c:715: !ret
  pid=292 tid=292 errno=11 - Resource temporarily unavailable
  Missing resample notification for SPI 32

Mostafa Saleh (2):
  KVM: arm64: vgic-v3: Notify irqfds on EOI even if not seen active
  KVM: arm64: selftests: Test irqfd resampling in vgic_irq

 arch/arm64/kvm/vgic/vgic-v3.c                | 16 +++--
 tools/testing/selftests/kvm/arm64/vgic_irq.c | 65 +++++++++++++++++++-
 2 files changed, 74 insertions(+), 7 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

