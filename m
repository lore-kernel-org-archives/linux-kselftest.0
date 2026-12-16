Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405198;
	b=41i79ASopQhfR4UVC0KH0Mfea3JJfiN8H9Axlv/n5criFalbnLDNrly31K90HnAl0tEs
	 dwVv4Ko3CxRs98Dlznthf158bYSe6oY5jw/IuTmOaxW6jrtk4Tz6F5DEOOsOvBoZRfChU
	 8sgtfncsCitYQ4YJeQSIvJdhG7sWad8O6Es0QXC5ORos8kRQnKsxRMB+56bzLQ4fYs9Ly
	 t/lhsWZ7GfDK1nyXzGAle6+UR5a9Q4gDiJTQtKAuBmsyTv0QFFJf174E5SCpur4FbWcIl
	 cvLzLWowvkGpynVqyst3mR6GJltaCzYUxgEJXYBhgZh8RL8unM80Acx6L/uohB1HziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
	b=I9X4gr1QWvaXkKF6dzNQ0vL92TDEFmsmsabOCDZimtvNA2f3rGs57BQ0NKnNEkjm5pic
	 cnKagqCSf6hsw+XsYgJO8hCJGqjSZtSaYDrZooYFdpvSs21RUHUqXqqZUmJyVw4dmuumC
	 uBPwAUUoiNOFv3gfAoIV/2wVPFXthn6xL+gKs7+PCuCe2790nJEHJUjZSjczoH6DIjbi6
	 oBkGx+YzX+nDmwJ3g2mSblyMTSzYZ1Av48CJL3b2fftdhMz/iPsBb5OWiMOlygbcpvs36
	 ABZJjdazYD5DfPjcdHQJYZ/CTkn53oezU4DGCpY8O7XMJ3QMcHVMsU9zPZi/9X1ZQwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="VqJe0/pN";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB012606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 07:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB012606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=VqJe0/pN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso13898025e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797405196; x=1798009996; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=VqJe0/pN6BYmIMw1w/HEG9xF7ABBHPzqQjx7hcbgW9pPwX6V/wDkgZJUTJoE96QFI2
         5CIzhqi+pH4UgNqHxLcnhb8TveKrO9+3NXLONCXaOxnJCaAYkZ1psjt8Se+PfTPuKefY
         tlVfTlM6Bojmv6fuvgaKXNFvdYIFOOm+gKdl9o/Wt6omA4j1Tj3Hk6zGzSu9MI1I35hC
         QrW6ZUvFF/9NVXjTqe1DSZZetH18IvhlxyUtUZcCWg1bQ82W63lz/q94KIqW7mGap9Zh
         KMD7wRrfoUm0KyuUm68ksBleQWSrDudfoAF/zmWVIU6TPV30pfrpWIeMA20mOJA+RK+T
         +xDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405196; x=1798009996;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NBSa4LHWyjLQa6UoAFqmYEaiPC5nNGpx7vsrAx5OfHQ=;
        b=I0NQbb1k9wXdeTyoSZrGfEnuwek53r8M2r1W7LaoGYjayTClmwRV8my/BCF0znCkiw
         UGJV9UA2nEHs31FWXMUV6+j+kA+W02iUWkI+zZVzS4d2y6Ea09dVzqpe94tHBfXmFmCc
         qOqmbk3mybN0fW1gj4j/XRxA5qo2yfrFAjPyCMb5mq8waxJnIOvZZxR0CItUHn/bH6qi
         V6QVJ0aUUW8wiHUwDmhfYHUojWjYfUDVcwRtq69mE5T0BEt+S4H9ks72IJz5v48Ejr4l
         ZecCFcB1h8e+fxlx0e7DX7/feBjoNbtPE30A9YF3V1qvlvx1ppL884J5SA9J23mm0RlD
         fohA==
X-Forwarded-Encrypted: i=1; AL+hErGicPzCQN2eXm04kXfuP1UfgekcOvadwa/Yktwt2G39OFJHAYxVs6NH618tKQlnMBccpw5GSMwZPnjbIAW95Ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uES87ab2Iw71JNeERYUWNrhc0B3KuttoduUvNUtqKuuB3rXRly5
	gpWt959CE1RBT5g6/bdr/1sm+w8Y/tFzOEclWrYgCGxhSlbMje2TAYgohmRDuUp+kes=
X-Gm-Gg: AZFdTZckTZEv7Ap8UpM4u46g2sTY5YhkIFHM4jdd7JTtsjtm7VkcIGUK9XJ/27mEwkU
	IwXPfZd9162zEAajdaEv6LEr6w/W4UccCSRWJ5CbVxnMOaJ/aXuurVVyLDnVHIvfGqDIv8cfbyO
	aQ7aVfCObZOaw6r02xhFVbLXeFFohUpiSoBOpuecn/icyYbf1FksX7pfOPvN+Tz/Tvc2aOMWvUy
	N3rRTDv0GlAUqcW9AMNB5smSHQ7z3iInHkf2OPD6mm6Id40OvjyHhGXz3M/fvU9pvgE5JY0AZV+
	gXDQXqy2o1gEgeiopRPOysEMSjdVY6QFpCrE4Cd3FCEInAAe9buj7xBN0SdAKfNtxh7SlzqR979
	xIeB/3DGEVWl9g7Pg1rbtcCh/OVKT06DnKGzOezUBB8dMLSnPppRODItlg2mWfidgouaL0Q6r86
	vShrv4S23md2UliCjarRl3BiL9eJvNBfzUwW1RBRv4617ZvlKfZa/+OpwqkFKnQr9ujIAcDQ/al
	LG8YM9RdqmXuR3RXN4CK9rOp3K0dJMurG7/UvCFhtRPZW2CxBewvw/G7dW4trtB+HFUn791QaEP
	BVFN+cdwYkXYcuFH6GEQiW4igSdOLrDv4uNJtB7q9g==
X-Received: by 2002:a05:600c:a10f:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd938cbd8amr19547705e9.1.1797405195892;
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm3663385f8f.49.2026.12.15.23.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:13:15 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/3] KVM: arm64: selftests: Add a couple selftests
Date: Wed, 16 Dec 2026 10:13:09 +0300
Message-Id: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WMywrCMBBFf6XM2gETSAj+irhI0ts2RaJkYhFK/
 91EVy7PfZydBCVB6DLsVLAlSY/cQJ0GiovPMziNjUmftVVaGc4bC+5ThVRhZ020ZnQOBtQuz4I
 pvb+66+3H8gorYu2OvghewKH4HJce/dl6R8fxASddzgCUAAAA
X-Change-ID: 20261215-nv-selftests-865c65d88e5e
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are a couple selftests that I had promised earlier.  The
first patch is necessary to make the first selftest pass. Together
both tests take about 6 minutes to run on QEMU but they would
probably be faster on real ARM hardware.

Checkpatch really doesn't like these selftests but I'm willing to
live with that.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (3):
      KVM: arm64: nv: Make non-shareable range TLBIs UNDEF if not advertised
      KVM: arm64: selftests: Test the stage-2 TLBIs by IPA of a guest hypervisor
      KVM: arm64: selftests: Test exceptions injected with KVM_SET_VCPU_EVENTS

 arch/arm64/kvm/sys_regs.c                          |   2 +-
 tools/testing/selftests/kvm/Makefile.kvm           |   2 +
 .../testing/selftests/kvm/arm64/nv_s2_tlbi_test.c  | 881 +++++++++++++++++++++
 .../selftests/kvm/arm64/pending_exceptions.c       | 562 +++++++++++++
 4 files changed, 1446 insertions(+), 1 deletion(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-nv-selftests-865c65d88e5e

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

