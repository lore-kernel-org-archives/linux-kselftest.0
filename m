Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013402;
	b=brTqBgsyw4bwlgnz5YOmn83fkv6ZWHKHhtnVTO5XubEc+kxLZr8E9fhSzUywWZA2wYXa
	 RGetRocjY9GCsNflU0+rziBYbKm3gVApIDNZsSCyZDThzXfheU1DZT+spSbBMXV6n6431
	 qJIElrVJXZqYVWMKPOc9CnEUmmXjpR+uenp6KUKd8rTZj0Svyun+/h7/meSRxysGmh9oK
	 ayw0IaF/wQvVlA+Cs2dWTC/czFXzcBIEnhxT+nJPLu1wWB0Azy+9NNNiZl0p7Ixs5FXh+
	 FvgyQlBd3TvqGPu9Tt1fM3IDWPOzIyeH8UEswEcnLkP3qmXVzOHPWosjsZf1q1azD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=;
	b=VrWQr4MOSk7R4BH5yTR+JcwFEFH+90JK0g6h+83WccBdGrOf3/n+9nNe8nde1ADNgBnc
	 MY72kZbDHCAUL6t7Xak4fwq/P/iOhluGdd6WXt8T5cddcwaE8Jey4lxw05GCTk+3LVbPw
	 mO1aQv5UDcALRQbzOiTXO3zUP52mlIBF6egybdL94WaDPDkoCyB3FBGKcjUoPEbBy4mGM
	 OXYInEUuj93SoBIQVmM/v5Lu5xajzE9Wk0xJxs5niyydpTigV7/DqQ96Y0mGpZtxUuYvD
	 oUFa3q2L4Bsw2r6MwH5O/2czGp7Z3A2y3yIq1BVO4GIHeTvcjwKOxkZUYqc6XXRv1Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eUOrFF5U;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDBF606F292
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDBF606F292
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eUOrFF5U
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57e3f40cc16so948076b6e.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013401; x=1797618201; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=;
        b=eUOrFF5Uv5pV4wk2X3Yrnp60GNOOBwTIICKMqMZAveRMkrHQWat3uvvGNsvtvR7lL+
         RnG4hDW4mVkOZ96XKVkSZ5kT+ZouoDJP2QT+sD8rbRmpAMj7m7DlQb+/wXj7OHMTOU2a
         /W2DvwvmUvVxM0vyZrOXoHswvkyOXYU4pE8pe9y1OdvpeoNOFoYyeZdC2d7HEOiZMh33
         9qCD0l8dOYEEUUmcIHq0OvBn73kLRL9QVxX2F99a3FDhwq7/X0X6Aeu+nzUbOsjX3SxQ
         VF4ShhlIR6E1FSZbIB0f34dxk2HHTqTYx9i/kTYVi5Dy01CCdRv2BTtRSthsoWuqCR3s
         ULSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013401; x=1797618201;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=;
        b=S+ek2sYVWcGI8PJfSjXxzHROYreml7fzILzc58b1pFi/bEMgegHk93JUCYQ4cy03Kl
         NYFnzoPOpyVHXXhM7YfLN70QLHRGKyXs9uRApswvX1i7Dvbz7TmyaTNdOi117ax281YF
         O2QBPllBRoVk2oZkDtN/vB8RYPuHJjPMrSZTA46nxkN80RbWuRyRAw5X0v5FUhua3JXO
         54wAzgRo9rxO5NJNPY3HmpKr7a9AxbwHAh1s9ZFkoCrLeYgJ39WF5eFwfsE28dLJ0rmV
         96iJiXP8mDqNqrBF9VUb7z8uk5oaZpNeSzUrLcphE07PlsczzuuylD7pCq9M3jn3CcWb
         HRLw==
X-Forwarded-Encrypted: i=1; AL+hErEIZ9UcTN78Y4Dk0SgUQ5egsxEyF7+dzTHg9JEUzlmHrVZGSq+2ZqgCjH0NyAO+TWQWsXa8mrXThQC4Iv3+re0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9i3Eb4pt6wK1RbyZsnH0+oW6n4To/BrKwtvgYKy3r7EoJKM9+h
	QoTQ6Rt+YCCKzCa7Znr07X6p6gyzpVOyI9suRfBNdsFHyh2KPA15Zt7NEuTuJaIlowlGk/+xg64
	FWr9JbTkU5RK5cxm35oeq8u7ihA==
X-Received: from jagd12-n1.prod.google.com ([2002:a05:6639:c:10b0:61a:c6d0:40f4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3092:b0:4f5:eaac:5151 with SMTP id 5614622812f47-57fc6337315mr4099980b6e.39.1797013400672;
 Fri, 11 Dec 2026 10:23:20 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:37 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-31-coltonlewis@google.com>
Subject: [PATCH v11 30/31] KVM: selftests: Add find_bit to KVM library
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Add lib/find_bit.c to the KVM selftests build using the same wrapper
pattern as lib/rbtree.c so selftests that depend on find_bit helpers
link cleanly when built standalone.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 tools/testing/selftests/kvm/Makefile.kvm   | 1 +
 tools/testing/selftests/kvm/lib/find_bit.c | 2 ++
 2 files changed, 3 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/lib/find_bit.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c6..c1b6632c13061 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -5,6 +5,7 @@ all:
 
 LIBKVM += lib/assert.c
 LIBKVM += lib/elf.c
+LIBKVM += lib/find_bit.c
 LIBKVM += lib/guest_modes.c
 LIBKVM += lib/kvm_util.c
 LIBKVM += lib/lru_gen_util.c
diff --git a/tools/testing/selftests/kvm/lib/find_bit.c b/tools/testing/selftests/kvm/lib/find_bit.c
new file mode 100644
index 0000000000000..5534248c663f7
--- /dev/null
+++ b/tools/testing/selftests/kvm/lib/find_bit.c
@@ -0,0 +1,2 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "../../../../lib/find_bit.c"
-- 
2.56.1.987.g2ec0ab4260-goog

