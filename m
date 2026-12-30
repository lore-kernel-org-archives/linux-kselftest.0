Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798603516;
	b=UQdMhVKkBa3csr/539teXNHs+s9G7aByvwYGzcg1pZ1eDlaEkPbR848iipVolHxSSJ9U
	 76A/h6K2nArKzK6yMCM5EeibNamlKmvw+UMCM5mVosGWdreeE96szoBS56DOz6Ud6l0kb
	 MN3zmtjnFOoy410bOUtajR8hbwS1DfaXCpZRZ7UKN9TAiZxrtMB9RV/l6J/24qrX+BfU4
	 TKghJmLroFRp+UJIsiQM3GE55Jmg0hNh4GhouEkpdFJo7KnxVmflvFWoOOij+2l3/OnXa
	 C/tU9DsLecumXgBYdYt20yEQWvlWF4a8wdZ9FuF8Bn99YmMQMWOFJljpTocBGp/3RJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798603516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jv9tHT+HRavSXHRj9THu+/EPGtwYWFcaMPByANQfyyc=;
	b=Cb2ozmOOYKHAjcgt7WAR3q58gABPC//TgowaFhszMWkHUutNk9bNFOkEgQhivBpfJbFI
	 EYaO1sioR6tPW4BKD9j1weEY+rUQdJAb54c1TJOsbNRmvjS+1PYNJjHQLhNlmUFHLou70
	 YPiuHL6CTCBexwJC5dLk4nv6NgeuwYcbhsr6QTUKKSwf6wGoLpFmS5OLItJUkNHiOJNmD
	 czHUmtJMo5t9L4kSOPErtxoI+QaaNeaySWZixnHLdYVZhWP2aMHqo3EGQlMTuQrI8ikG2
	 ucokIDOAh1k8poVvPlJ7/h1zDq6AHNhSdxUhBDqj+iHyMZ5KWir5unDxGtRRIavWWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDj1N6sJ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CD2606A335
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 04:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CD2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDj1N6sJ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16184633eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 20:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798603515; x=1799208315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jv9tHT+HRavSXHRj9THu+/EPGtwYWFcaMPByANQfyyc=;
        b=sDj1N6sJk5dKkzbfNzPgGu4k58/a7jDdRc19nzDRtht4w57pR3CL1Wtk1n0CEX6FPr
         Hsev0fYLQ/AsXl4Ya3Fhy0zpZMp9aKn5g464jPYDFkh8lK67XQjSWxFhOaaajdkjS4L7
         jc2kCrf6i6wxGBiClqRDdlRRGgQxzC6MzZeaq9O9bNCJLnOGILjB8QTkMxZN8CmHuBDg
         wzwIEfDfqndhvxdvBShyA4YPnevP/WdpG8Ak4bXKoKE4h3GQ/F/EdLNveB5S/N941QfE
         YsGcQ0gXxkGCA/3+b8u/aN9JqAsahNTR6eL36zlIL46cm/g/KL5ckMQejiT6ROT+9qN6
         rnyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798603515; x=1799208315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jv9tHT+HRavSXHRj9THu+/EPGtwYWFcaMPByANQfyyc=;
        b=cECRwmOX3MVqjd7bTHJvhkckGeye3SwU3COjypNEBrtBTz86w/uPtjXwGq35VXm7Rk
         wL+Mr2T1sfsWV3/q3S0Y2vE7ZPXjFA/xoltrM09IDu9Kr8c41UPCfrTv+vVtt9QuiGr0
         GqGnv8H1s1UQK5AA492OoL5jRNRbVIGza8EF326qzVEJ0gVhduXF3hZ+U8miqK6dP2G+
         EJ3pJT2kJdV+WRctFJqCAZRd8HpDbXZSzdjqapBl83P5GTR5aXv9fjnxuFDk/9m+drZj
         XMh1rnPCXcPRp/hYEVuVEnGGCZTyephX1sX7pRLaFfUnnwsHQl5zT4CC50svkHh0sPbV
         GzhQ==
X-Forwarded-Encrypted: i=1; AL+hErG+cNJtufwkbrqTsGH4eCXuieXQlBONTPCHAhmxIIDmZRF1/nWJV56x9losqA1XcuVWpjZ2ogAgGSw+VCuxEzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ7nxBmqaTs1tWdEbuwVX/9pAiR/oyseyDK8I4N4e2BPgvaMN6
	9t4rQRsYh3h4VSmSlsHeRw2bcCgh6xeHIZlUoj9hrJQF3bbvdKpelrqL
X-Gm-Gg: AZFdTZeeGjlaf1JTXjXl8NAo6z8h+CizDr4O9ZVuO0n6ZJYbEK1jg9x7Ue6uQZVHZ/e
	dZa0kffnYZqDsBRFxQb1iHsasXGziNuFEyjdehHbGZ/mboziN9XxmfUED/dqwME/07MkU0usXFB
	oB7fS31woinsFAF+f9/ap5AEQLnjAazMul74iB/BqfL9rLQ/erZZfyCGOoNpwfdwh2wqcz6wmSQ
	fmnJw6h9BTgJQjkYu19lwiFeehZQlelxKFWCvLl1TWXurNU1idmG5Abve2QB5wYrZ5vJNfCh9Q2
	6n0uAt0BXg/tNbT2P42Lupcd7+2uA4lVE4fC5g5eqb/wYaHTqYwlV4ciMs9J3trpw+XTALSDKwT
	25Mm6BAYtTD1w0TZLGDgm4JrMnXNyRA5W4vPAPhMU/nQm+xNLgpq3Qifkz7WsdS/+X9Jw6VPAZm
	tesHx/YmolRhvA7H45qjI1xdM0YzVBtBoXTIkPBsh5LI85dUAbt/2zVxqtv7L3UvtH9U74q0CGR
	WhlPUPjXqsdXbF7T2bcEFbesmcDjef5fXSFIp1PjAR/VLF/lDgfiZnw4WoLlRxRl/lsXVLzNjSO
	YfvZCgRPa8Ak1lWemeIhzP/zTO99MxRNdqrC2rhGtShXCh+Wl2xj4AkKth+FuxDMNTj5qr9lCP0
	YR/VwHuFMLRcXmMwJRuNrZJSsHSJDXw==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr37907932eec.5.1798603515185;
        Tue, 29 Dec 2026 20:05:15 -0800 (PST)
Received: from localhost.localdomain (177.137.5.47.net11.com.br. [177.137.5.47])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm55421170eec.2.2026.12.29.20.05.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:05:14 -0800 (PST)
From: Augusto Cesar Perin <augustocesarperin@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	priya13swarn@gmail.com,
	Augusto Cesar Perin <augustocesarperin@gmail.com>
Subject: [PATCH bpf 0/2] bpf: Fix accesses through a pointer that is moved back
Date: Wed, 30 Dec 2026 01:04:57 -0300
Message-ID: <20261230040459.1171-1-augustocesarperin@gmail.com>
X-Mailer: git-send-email 2.48.1.windows.1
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

Since 7.1 the verifier rejects a valid access when the program moves a
pointer to in front of the object and the offset of the insn brings the
access back. clang emits this for a loop over an array. 21 of the 77
programs of Elastic's quark were rejected because of it, and its source
was changed in July to avoid the pattern.

Patch 1 fixes it. Patch 2 adds tests.

With the series the 21 programs load without that change. To reproduce
the failure, set CONFIG_CGROUP_PIDS. The selftests config for x86 does
not have it.

test_progs and test_verifier show no new failures. In veristat on the
selftests nothing changes outside the new tests, except the cost of two
programs:

  verifier_partition          insns
  loop_disjoint_apart         3277 -> 4694
  loop_disjoint_apart_bad     5662 -> 3173

Such an access stopped the first pass over them. Now the pass gets
further, and the verifier adds precision in another order.

Augusto Cesar Perin (2):
  bpf: Use smax for the largest offset of a memory access
  selftests/bpf: Test accesses through a pointer that is moved back

 kernel/bpf/verifier.c                         | 24 ++++-----
 .../bpf/progs/verifier_direct_packet_access.c | 33 ++++++++++++
 .../selftests/bpf/progs/verifier_spin_lock.c  | 29 +++++++++++
 .../bpf/progs/verifier_value_ptr_arith.c      | 52 +++++++++++++++++++
 4 files changed, 126 insertions(+), 12 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0

