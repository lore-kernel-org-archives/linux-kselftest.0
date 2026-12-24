Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105403;
	b=Be55qq5RrmIk1qtjqIcduHyF2y6aom7TIQTGTvhQJ19pAvtFk71PfJzivrysyznDuMmg
	 xj5LKWwz4dbPEUOhWQxNASJz/Mg1z9crhKRMzdxuxA2GFqNn/oW6tm6/rfBdWxq1vYw/1
	 Gyf/U2Bu2gBhqANQs/8KOILirb7CCJAsNCNtTCSKq3Ygm9VrV+9BmdhbOhbo9Q1DDpbHE
	 CKN74zfxAHWHJH9xlmXqAnkIjI3/ECqb8j5Vfq+hY/MvZ4UjnHYxlybOHHhtZkg3uxP0z
	 vV9MZVoQpHCAl+tnVWGEzKh7aNXr1rNjurNr/26w0frNr41qMpptulZDdaIfQOQ721g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
	b=PvY5FXrzdkR+xKYPnZvFSBP5wr/L82IsFTMv1oBX3G8z+55Ua7aEr918hXBZavjcPzkR
	 WAeRqYc4xX562Wrvp10GWEnLtj2dT4JdKgl0EX3mvpCq653Z6gxBLswMMTJyCqsUYn/im
	 uzSaljrAFHr0+qH9zV1Yo4Fs6mC0zlURGChhTDAzk+ypOWBi6DpaBbGGDym/IErR8NZsB
	 eYghVDavHB1w0HqdlCSrRecErBtwFg/hH3uGcByFTMtSVkibi9J/H6e9mkTF56XHwKHHH
	 qKBD3U3pA/d8NjXjH9GTQ3fCw21FFfKzXdcIRPSrmtFBQjEmg2hX8iNIGW+eFyUYxtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HpquiB;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5317606A324
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 09:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5317606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HpquiB
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f720af013eso18233875ad.2
        for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 01:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105402; x=1798710202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=s0HpquiBD/2d8R3BD+mHMiV57RCF6hqeP9EnBGgvG5gpj5qnSaRSmrgOrJrkNqNYVc
         DzfkwboAr/qFQogkzpdzCItNqnk2DkrwqI3q2Ys7OwPj8DMJbHGzdJKUYsYkTrEFKFME
         hf/FGOBJ0tAmgYjSnv99SaqqLrBQX4vRkaCog/G9J5c18vJG4Pf8WFQm8V952r+6I49L
         SHa2TM65kRVHuNwrJyKdv+TrgG5XK95MWqkrA3HI73qH8nXvGbtMLfG/0zfTGVbqec6e
         qM36lBKkkRbCQIb3PiRX35tf2jFhGUKLUF5EiI5XnazJTfHV+sgqfBfa6R2JmPZrGIzB
         bYgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105402; x=1798710202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/70RQZMe7MbLFmDYwKb0NTGR37oHSSdJX8xGnSxcVws=;
        b=fYg/oIySZNnzCTkX06S/uEjWklodr4e9ie+JVLg7A5wQVe4aXoGttxsMQU0cBA9CIu
         G1aX9EsOXeyH9Lv0px9lTWtdV9Sgn779PkZPBf/t7CgBnMb04dKZIjYZjcg4gmBXdsPJ
         /Qiw8CKARS48A+yB97XosbXVTPmxfalLZLHRAiaEPw08eE1t/qNMc+cABFZ/9ttwCtQY
         SB6pXvh76QXJ8PHmudjzXwX5DEh+BY/fNAjwiwavaOdMJFSrUepl2wiLgy3fD7zvWmTn
         calhM1NinS8+M3u4LokZM4OPVnGgCofGK19/Lk1pYDbcUY2TDvGKCk5NR6m/QX8VkDYh
         7fJg==
X-Forwarded-Encrypted: i=1; AL+hErEJBamVULhRtaxsoH3K7G86BB+nzNbqdlwochHgZgz/YKmRq5DiA85mrDQz4uSmXuLDsk3+EuB6rgVLyvBJoKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh+3pmw5YjjzNi7zjlcP7d8syoaHimbOvy+BfIyW2Pv1GAVsqk
	gXaVuC+c36p0kXgHVK5J2Td4wZA05FEgmBioiy+YyrukPd/bLbJWYaDI
X-Gm-Gg: AZFdTZcXQzZboaZdiZSNnZAd9+68y9Q6mmueE+8OY1VfakTyphGRjoFEXJVz25bZ/BD
	zHzr+q6SqvkhSJxjFSJCcXa3wZzWe0QQqDQTjP/ASovP2QX6q0rJJ20w0gMYEmT05gPgGPyp9UT
	lhDFu1IvCkrk/n4EQUiy3WHYFJI+zu5dGi0UVfIP3d5UesUEbRzgOEAniQGbwtD6evBbPDlKw72
	c8Snw/e9M+pcz16k5dF76rRIJmvMo1UIsfsjtuR9TBXIYLIPEkykLHPMNtRrqO6ExA6rRHtOxer
	HChy4+pqtgUPSZJIYEM50Em/Xg7gnYTHs5ANrhynjbYL+rVAkQQV8iOL4Jsa+XbX/FqvcR5QbAy
	cq5H14ruaqUZ0E367qY+SnwZXIYTOsXbhTV7RQlZ5V6hJYFWAIgOFsrxzWMM7iorjUgwzj0PuQT
	0btQIKEuaZ1eqA/GSStGV9GZ2U9oT7f1oXOvMblDpDo36+JTHLaTWUt0CdRGs+TtvMAJzn7AT40
	2fgx5HyYr6vtDzV/yr9QYxEM0yjMCe47kOP8ZeD3NYSAInYThxVrtzCWvD5ZXx7o5BQbOW/+h1d
	iW3buaKCdPVlU+celYhB3emKyXfVivHc44ZTp3J5/ZjLIOkxk5K1UhAy0reP+iKKYA2X8NdnAcN
	4iOkOzBu3PCq2kyxZ3PrN2BOr3h1paA==
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr70402005ad.5.1798105401966;
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm78859135ad.34.2026.12.24.01.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:43:21 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: anup@brainfault.org
Cc: atish.patra@linux.dev,
	palmer@dabbelt.com,
	pjw@kernel.org,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	pbonzini@redhat.com,
	shuah@kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhouquan@iscas.ac.cn,
	"Yuhang.chen" <yhchen312@gmail.com>
Subject: [PATCH v3 0/2] RISC-V: KVM: Add PMU event filter support
Date: Thu, 24 Dec 2026 17:43:09 +0800
Message-Id: <20261224094311.1032167-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series adds VM-scoped SBI PMU event filtering to RISC-V KVM.  The
filter lets a userspace VMM restrict the SBI PMU events a guest may
configure.

The v3 UAPI stores event_idx and event_data together in each filter entry,
following Anup Patel's review that the v2 event-index-only representation
could not distinguish SBI RAW and RAWv2 events.  RAW and RAWv2 entries
require an event code of zero and compare their valid event_data bits.
Hardware, cache, firmware, and reserved event encodings are validated on
both the ioctl and Guest SBI request paths.

Firmware event handling follows the SBI PMU event table.  Codes 0-21 are
standard events, 22-255 are reserved, and 256-65534 are
implementation-specific.  Code 65535 is the platform event.  Non-platform
firmware event_data must be zero.  Legal implementation-specific and
platform encodings may be stored in the filter.  The current KVM
firmware-counter implementation returns SBI_ERR_NOT_SUPPORTED for Guest
requests it cannot execute, before filter matching.

Changes since v2:
- Store event_idx and event_data together in each filter entry.
- Validate complete SBI event encodings, including RAW/RAWv2 and firmware
  ranges, on both host and Guest paths.
- Add SRCU-protected VM filter replacement and preserve ALLOW/DENY
  semantics.
- Extend the selftest for Instructions, RAW/RAWv2 identity, firmware
  ranges, invalid inputs, and failed filter replacement state preservation.

Testing:
- W=1 CONFIG_KVM=y Image build passed.
- W=1 CONFIG_KVM=m Image/modules, modpost, Module.symvers, and kvm.ko
  passed.
- RISC-V KVM selftest built with the cross compiler and ran statically in
  QEMU 10.1.5 TCG with both built-in and module KVM.
- Instructions, RAW, RAWv2, and Standard Firmware Event ALLOW/DENY tests
  passed.  Firmware boundary and invalid Guest request tests passed.
- RV32 and RV64 UAPI layout static assertions passed.

Tool-use disclosure:

The original v2 implementation included assistance from
YuanSheng:deepseek-v4-pro.

For this v3 revision, Codex was used to assist with kernel implementation
changes and KVM selftest development.  ChatGPT was used for design
discussions, technical review, and test planning.

The submitter is responsible for reviewing the resulting changes, ensuring
their correctness, and taking full responsibility for the submitted patch
series.

Based on 4f069ab1ec243e6b60dc438772905855c60774e8.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>
