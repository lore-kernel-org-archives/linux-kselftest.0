Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404811;
	b=dAAfa2Hf6HH0Ljdc8whbE5mFOAKKdYMVXld8cgUCw+gwlJ5F2NofRhPkiD4JlSKl9Zpm
	 I0NEDiqbYQrFiVRVU1Ol9f0wkIh3YVckmCF74Pqbi216mHvrhr9yxE4+6SXmw2J8w7ohJ
	 YLKNCPpRWSRwXFh/6Tb1543CG7KJkHwUKD6RSyITuQnCa2TTIWD2XD7ciKAAzcsXWMxa5
	 lpirMRvXQvxnyN5S6zxVz7oZqMDcqSXTj2T6XsXYdPjeU8kQBnw7tDukxZqkhCa+gCKCB
	 Wmyj9LuiC8dQXAhqHuDFsRKtFkt/1ay7jHcIDHVO++IttaKdeXJNyBLXb0bQmUXGghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
	b=GrR0ZboRWsmzulpP/DgU5chdmWF0r6xHKLaxCEevT8WOw8DELb8Kick8dHLyK+F+TkdM
	 LXX8Ispiv0JpbhVvLG/8D40S5TZYmhY/CXJlHd02U7IpNmWo9moeI5I+SHgMjQ9yxNBMq
	 WdJeTyQPRXXT/Hl9lWqZpePWs7xdTz+FWqdrrV0hKTv5Fljys8pvFD0GGg+vWZyvVi/6/
	 tY9yERlH52dhjHLgjzqheRPrPucCS4PiCLYG1rkQ6Q/6IqfnBB7LxT85ml8XVZ7zpule4
	 NAZS/2yDD4z0zUWXtvnnEoCMiHlvP9CT0dbzGWpfy/bTvx56sOrxub+h/NZAcVGMgjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZc7Bszi;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61077606A32F
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61077606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZc7Bszi
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8df56ef2a1aso42053b3a.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 09:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404810; x=1797009610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
        b=TZc7BsziCxP+QMw4vzFXpulZQQQ8C3kIOUyORfig8yv7SKsX5wCYBEEBvj+mTvrv/Y
         kpk3kKSoeIPDmkOADEjnZkztVN7PUDm0MmvPq07ErIPpuvFZLFt7Qql3OmpmkhLY6Rhm
         FdbM4SxZ8bCU5lbnUbOAe+wrzhKvQJF/FoAZabvW5nEgsx97uGq2x0+T3Eol3yYuJr79
         ny+wu1DKSOCCUIe0iGQylfrFKlYQJ6TZ95DFoj9MF4t2zUkCdziKSkqixS8m+lgy5ey9
         bxMvkQJQKmtpkP//E+d/ChD7uMf43s7a8MjzlfegHDN3rp+5//UBwDZVUyLIIfmYndRb
         Kq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404810; x=1797009610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
        b=fWGcXvbTiMaxdJObxvtgLAE/kGhpeEQSXsMu7UCg/Ur35wgAPsNzdUFefeBHU9yKxm
         IdEfoT1kF0q9tkMp7qVuEuXnySv5WKfIIQTcRR135jAykiDQ0QFjTCBuI8jDJzjdGucQ
         pcAQ4eu+OFZ87CNuowlNCxDig1ypn0Or1FtuXTazMsDrY6vcdgkXdj5ceUNFirQWuFpI
         rPXNwpkGHcVcJLLkhvs1cHwLh54gwAXP4SqQ1o4wPJuXev5E985H2cUos4oK3NOmEHYC
         giRNrmZk2U5Ewff1UAx91bp2EL/nMOLy+yo59PIPnwRDZzwuxSTrobfoKsWuHQSXVR86
         5Uag==
X-Gm-Message-State: AB4q+uEJ0aSgAp84bgsUdgcyVa7QPDHJI8sH68hC28LO1BUuWIcKyNOA
	WV+NdJv4OeZZGcvqUnffEDPNDyXbC98KFdm5G/MFYyryURzkyZ63YeHC
X-Gm-Gg: AZFdTZestc3mCj7grE7eMbi4KRS2nl7nUsVZYzHGjJH/EDCXxhQAcxyRmZwF5HuZ3QY
	FMp++pxHAq7Qh1sBmhLE1Vkpmi030364I8UFFSjmCQGYN9kRotmznSImmzgkQb9Jp3k5lJcGWe+
	7uNNa6UXcSfeCJhR+JG4jMKWn9MUHYbpftNVx/gLOFqQ5b3ztJTXcHxctUA5Va26LD3Mrr93558
	N6rbUI11u6gzh9x0NXNhsIH7T8gzj0o1blU8m2URVsEfoGAvOYeBNLbFw6KO7UqS2I+KTQHbOEA
	aHRYYMbsIkIvgZNLdHSBi2qy364RYdNbZKVVDvEu0G8czYuVsBPvo6H5zKaHfPZ7PXajAuMQmGv
	V/zYmMZ3//slkQ/lySGo02o1LjcqfKKehJdnk7EGQ0LVxDMkMMr/dFbViW+wDHtkGg6mWFJsC5c
	3vYv7/EHn6j6tiSTPOyeq2moFg759uqr3Ukfr2YO96UfneQmNN9193L/NxFzqWZcAGe4NfVryWS
	mxkIlyd8W9rhXVWEUc7C+9cIRFR//m6U7LulOLDnLkKtcr0Fr3bvTnoasTUd9caY6BKzkNxH2Av
	KcEFlMS2NVv75jeXcmewPSIrxcLRL+QF+tnqU+M/I69mGCws+wrLSzHxwxPHDCAyCRY/s+Zdtnm
	RRDy6tW5NbG2hY1mGXJcpCnDtyBPq7MX0UjPDs6+BtFZItiYvnr5o8bOJ6eJUy/bnZg==
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr2088130a91.24.1796404809321;
        Fri, 04 Dec 2026 09:20:09 -0800 (PST)
Received: from fedora ([103.159.72.81])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm5145515a91.0.2026.12.04.09.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:20:09 -0800 (PST)
From: sifat <hakim.shifat@gmail.com>
To: shuah@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	workflows@vger.kernel.org,
	sifat <hakim.shifat@gmail.com>
Subject: [PATCH] docs: kselftest: fix nanosleep test selector
Date: Fri,  4 Dec 2026 23:19:44 +0600
Message-ID: <20261204171944.109174-1-hakim.shifat@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The installed selftest runner rejects timer:nanosleep because nanosleep
belongs to the timers collection. Use timers:nanosleep so the example
can select both timer tests.

I identified the mismatch with assistance from Codex and verified both
selectors with --dry-run after building and installing the timers
collection.

Fixes: 4c8511317b4e ("doc: dev-tools: kselftest.rst: Update examples and paths")
Signed-off-by: sifat <hakim.shifat@gmail.com>
---
 Documentation/dev-tools/kselftest.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/kselftest.rst b/Documentation/dev-tools/kselftest.rst
index 0772525..68d0f27 100644
--- a/Documentation/dev-tools/kselftest.rst
+++ b/Documentation/dev-tools/kselftest.rst
@@ -219,7 +219,7 @@ To see the list of available tests, the `-l` option can be used::
 The `-c` option can be used to run all the tests from a test collection, or
 the `-t` option for specific single tests. Either can be used multiple times::
 
-   $ ./run_kselftest.sh -c size -c seccomp -t timers:posix_timers -t timer:nanosleep
+   $ ./run_kselftest.sh -c size -c seccomp -t timers:posix_timers -t timers:nanosleep
 
 For other features see the script usage output, seen with the `-h` option.
 

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.56.1

