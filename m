Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266837;
	b=irtYriHK4K+cMJ9of3dhQeDaYkTugJ8uwxHjhfroJ94ClG1Psl0BqDUm+hEijC9O8mH+
	 N5eV4JL5TfS1d8gJIMZ5ntq5vu5m7onaKzVXRgJmGcBzf0AVwICKF0P7RdVT5/yBWf4yO
	 La0ow0X8G9Q7HUDcUcvqSmef2qVLFc7dRoFbmheMwkurkWXj/cbXP2CRU3naxHWMVe+hO
	 v+7LixOqAuQ23QojAakC5nS2/GTcs32HEI/VhK8wkTiiYT6uqwGmsZMqY246h8RuKF1A0
	 amtAj0shNQCGCTOTWoRXe0LZdINJm+xw9eIAWyGrqUa/SmVBhu3ez0ZbtvnUS699oJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=;
	b=Q2r3f3g4ER6Br3bKFMSZkdYW8H8HBoYcv7UUJr8e6IP/u9nk6gNk7r/GLFwJ6uwBhBac
	 pwDVvEwxHHiW9z1aUPg70Bk2ZZ3NYKj9YlWR86jgYwSjeJ5MBVoTDctmPKtEapEnRWb0T
	 DEh8bDeXgAyaUVBaMxDJpoGaDEvrOGlLXQzU3LN8P5p0q1z6cO3p0rifryocD7XJO4EKz
	 b5+PeFgW2Urbgsiij+0V2tkYbhMdG2mfTKGJxV0kHV74Wh1d6MukNe90zgKcRtawwp8UW
	 45xani4kHqnZi6YJd3OEMMMt64ZblPR7OPpwX/YpQYH67lsoni07+L1xdy+IketuHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szuhe9DJ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0594F606A68A
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 16:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0594F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=szuhe9DJ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1876056eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 08:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266836; x=1797871636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=;
        b=szuhe9DJgPYdeKcGr7xxXtQVweCG9rEP9a039N1/iRXYZv6nYgd34UM+auNhHf+R+D
         jjwvo4qnpNHKxsK/5sfjeJ/JOlr23nUG/lGqKz69PPAM+rTpJfdKu2bFI6MVJUJ3nky4
         gQLgWh8ZgYFjsy98sAUgUIQ3Eaouq+QWS58tCFH4R8f/CVb5/D4M12Jdi3PQUGzCix/V
         sBg4Sj+HX0S/s+t5+/E9mV/lLY/2qikq9cKlXYR7SnXJwKlE5dFm4eIqcdrHrZEgklV4
         Tk/qc/E2I8WN+vZ7xLN6eqlPf1aE/EdeGWr4a98U14qI8WaD/uBkILp907vgl+LPemrm
         1djA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266836; x=1797871636;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t+JG17WqHZXCp1we0WFwJUxB6sJFyiEkvp5bWNW+kvM=;
        b=P+Laixns9rmNYh9EhAGbXQ8WvZL/sH1HktEMYJdDSmEkWptO5KIH5CAlVQg465VetS
         U0Oz+YEJoPRfWOdrP1e8d1r2gX7Rw9Td0+fF6Vh7nqhXHdTv9tQIDG82Iir+qHiXrLYQ
         bYOLtZNWDqKSQq1AUPMjmKlXpgAn41zaNk1m2IAguXlx778IOa+JvzophjHcnaJEL4Gw
         VrmELfajRXAc/yKLdyKIafehmL627odErN4NWM7Vu3zMkNbAYC7uGJIf5VcHxVjsQo9B
         WEkfE0MwkEi6ROcYiYKqrJJMkL9Oqasx0BedWeqTM9yDqLfNk60oaACRFeFK9ePcKLf2
         CNxQ==
X-Forwarded-Encrypted: i=1; AL+hErEOtdC+gvIk3eP1bzoJNc2jW9b7pRZXXJcpyUx07bmPJG1Aj7GbWDAYMrYgjRU6aM9Zi0SUAABKdaJ7r6DfXf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi+1bfp1adTq4o94UIKjL6/GV9tZFM8Y7fdIU3qf/Ta64UvZIV
	xbj3ijq3d+EfEK7aqW9Km5fAccA1/Eb/Ww1UyWb9y8Y3Nm+cdcdzxL0b
X-Gm-Gg: AZFdTZcQkHDCMiTma0Lppp+eSX6FTLKvKZhXGzUfSt/LKtbVBAiGAs0lD2fXGftCTtv
	Q5ap2c3IxflDZyb95VRMykOPB5PTWI+g68em3Sf5Z2pq1dybxRskmF9AlitbkPi17lEk0Zs9AL0
	Ml6qF+7U7R1euX/kh13ewt2yYVa3hK+PPJ6hVUmtBSsOly3hlL+/YBngguLx5eWkiOQy2Dk0kEw
	1mEstHLDM9rLv8IReuCvxdmycXbn/wD6VGMa88zXu+Dmfpm8U0/GbMlyqgpuE7gwVXN2LTmTDRj
	Fvpv/QPg+gGBO3xEmOIE5L177M8BsCS91S9XFpxAXpoE8baJrN69OM3pTruu8nXbTpC1psPvWlR
	+/0luYZYlciMxOAsQjQ16OwCVlsGvwqIBwfnqb40u4Y65ENRGHiDUQqbvw664hdjOyk8PdXo5mO
	h5UqMHD6DhmoEwyMEm8moMFqLBh2covf53hmpXv12ACriqFmhrdHjN1TWrKStH5Hiz6R0L89UiJ
	DHBL6vZ4DF2/+E54wtFVr4O/3oVNFQE/8VFWxvQBEvsK/wN2vK1wi2MwsNPbYGunJp7+7XAbq3u
	yqk4hE0pFIAio5c2/WDLuSM=
X-Received: by 2002:a05:7300:7f9f:b0:383:729:cabe with SMTP id 5a478bee46e88-389fc94be1emr6789479eec.19.1797266835863;
        Mon, 14 Dec 2026 08:47:15 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm32052519eec.4.2026.12.14.08.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:47:15 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Brown <broonie@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/1] selftests/arm64: GCS must survive io_uring SQPOLL worker exit
Date: Mon, 14 Dec 2026 13:47:10 -0300
Message-ID: <20261214164711.300805-1-ivanrwcm25@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same test as v1. Include linux/stddef.h before io_uring.h.

arm64 kselftests compile with -I tools/include ahead of the installed
uapi headers. io_uring.h then includes tools/include/linux/types.h,
which does not define __DECLARE_FLEX_ARRAY. That is the build break on
arm64/for-next/selftests. This replaces e2c22fcab26a.

v1: https://lore.kernel.org/all/20261030170046.439736-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  selftests/arm64: GCS must survive io_uring SQPOLL worker exit

 tools/testing/selftests/arm64/gcs/Makefile    |   2 +-
 .../selftests/arm64/gcs/gcs-uring-worker.c    | 256 ++++++++++++++++++
 2 files changed, 257 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/arm64/gcs/gcs-uring-worker.c

-- 
2.43.0

