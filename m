Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737301;
	b=ceQIEUI4uPms7JK9MfPcprScLpPJTTVLyvAJDHrS3ma2WrrmIyo4NvmGuajdUZcNBYUo
	 WNQ5o0Q2L+zJ0U4siadFe8A7SnoQeYnfnYKEbYqVZ1z5JWuhGMHm32MFpZ8yJYaPw7Odw
	 SkWJGHA9l/odbGBJheaURRDUfy5fy1WjxlC4gxE929grtYeIf31+q2xtzSqu4gO4iUWft
	 DU5MLvVIfvp/7HZzJb6nOyTIUi8hb3sLehH6g93UeTteCf5KSOTVz1pLsWKkPEd+ZcaK0
	 HjqirrLMQvUDUFEtdoXyiN61vAJgz//16UnFazEO2PYBGaeITNi75Le3TFEhpR/u1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NrBvOTexQCVF9509shzlnjcbKSON73qIzhXLp7OgYio=;
	b=MzAUvGpCjMV5TNbXHKd8LnCT3OxPrXe6gnDSVqJGOEAQ0prxcy2Q3AeR64MWPwYEyjAP
	 85Hp9gg3epVRxO4l4/sn11+2a7ZnYlW4ZbtGHVVpoTdTeDWBU88AiDfPUJvHYtUo9LEU2
	 S0grufMiGE4zOC1Wr84ZBw5x9Sy+VSphcgQJP32Y+JfsWOHo7tkLkhALc/03kzCSfgXMF
	 n5bKrt0VLv8jM8TVdUGyRh27W1kejNDn4O068priSZ/e22QQ0IvJ/ItOhExzdKZWodMhi
	 DltoAHKjIj+e8UjkmmDIdnmqTDwe8YDDs12aRpfMB3OpGA9fNOlUntg21Uv0x7ynY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rBb/Kg+f";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D619D606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 17:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D619D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBb/Kg+f
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5143125b3a.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 09:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798737300; x=1799342100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NrBvOTexQCVF9509shzlnjcbKSON73qIzhXLp7OgYio=;
        b=rBb/Kg+fkhgJN6+D7eULr8LYU4GZWOiof/4rOeGmZygOJkV/2OQS/PavmYxkZyLsPE
         PY6cOqakyZpbj62uyxOClIIHPibyiUNnuvEs7Kw4SPyyunKwVHB2zNQSt4++6ll/m3kO
         eOwGFy7w+UkN2AZ1Q6F8thMe541nN1ITFvdB319HsmimKvqTPR+/iMrBZmc7IGS5Kik2
         DHkdVrHj5IppS1D6GAm6bTrCub/i3kmWLYWIB+x1jOufkYaN2lO76GGguliRmPjZodA+
         FaWblI2kWyQoW/1+utXxqQZPdG0m8MBhhKLiktnGRa6PnFVQ19F41QMokZs9uCyTPufU
         /M3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737300; x=1799342100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NrBvOTexQCVF9509shzlnjcbKSON73qIzhXLp7OgYio=;
        b=lSoeGxzb+QIeqiJtMCIa9SSr+ioYKHKDPN29my3Qlrx29yVj4ujdrkyn7jI/yyP47q
         Vo/O84wVQXndZ3mPuvYXgZ/AuoyjEHb+ovDV0vB4a3W4C8KSo8ne0Najl+WVqnLggNUM
         YlhUB1kNa4d6PdH8pVfgIIO5EkUlQ90J9ukVlyRout6on960A+Xq0PW4+dBUhcKDw6w4
         yN2zc/llGFKhsjkJ34Ym9lhihyUb+MMUgbTKgKiFtx57PoTPfawXcZUx0KxG4d+hbxZC
         vpGQikx/hg7mF48ASy7Uoa4ElJoPebq7/2/RYTCJ/XqYGF+u1GXhF7CiVADkDls3l2+b
         UZRQ==
X-Forwarded-Encrypted: i=1; AL+hErFA4/iv/qIrHm+gBdq1wUgtobtj3BxJdNiN0FfDRQu2Am1mRn4bnQ30ZG0HwJUTcBoo2Aym9FLtqpTkuaAOkIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFASjqBiIJQ6RE867QwMDOAsmUpWPTtIygcBLLyLEHSwImwommM
	FIHknZPJFY+gNDavF9r1WNMPqG2P2gXBnaSEP4D5Wpzx+4Uuz9zQjX0z8fKX8pwI
X-Gm-Gg: AZFdTZd50PlOtJPnyOEAwHrc1vYAYvFppy8H1OTHlLed84YHN5de12oQdn5ePzOnieh
	vjVe0vyh8CyoF+n3d5jRZB4jeX1GyygfB/08tRakGykFYi9Y76sHTfWWxOJVWSaVXqZXAVh/H2Z
	UlinxV8FF7BSy/fivc8/nOSPGQLB0a0Mj0G64R42gZL2i7aQLb97vqA3wS2geD3Kro6mXUNZBF7
	4gSsDIuHYAq0bP+or92Kz09NkBcVzosaZkIsNKmcKUkWWyLqWjuxQXVp1e1FiqwQthmne/IkjJE
	omdf7wS++R6wGbxhSHaP/R97m0T/BCeqCl+HhjBr4AV3MDGr9J0NdyZ+SC2bXIRKj1fpTsnTUrP
	kgDMTPqLHdR0kZqLmLM2GPN0hdEBZ4AYmzpT0Da46gP9owwIJbyCsyS5zaCAtIiC1DM9wlPa/lG
	HEElP6Ove6gy1wr80KABjDWNEwZm58GJvmlr3/VWJp+pddkejo9l7S8/2a2syhN7NHvXLIX8veX
	5pTSVp7FRDK8An50g3pMJW0BE5jSYkHwxG/nUGzhmrJ4v6Pqd9OyRx3dZMFC7/EMcgRD0SB76Ib
	Ifa0LVcVgCbiCIHomdCf+yb5mtAa3e0rqIc/lokvYU5xhQOr0bAkmopwNY/vDc3c9l8BPigSUVh
	x/YRfvF+pO3FFunuv620nliKeygl7WF592vsu8iOrg2y65wjpst85Ta6Q7+VU135Z
X-Received: by 2002:a05:6a00:aa89:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f26fc40030mr18441497b3a.34.1798737300068;
        Thu, 31 Dec 2026 09:15:00 -0800 (PST)
Received: from fedora ([103.42.228.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm27502151b3a.25.2026.12.31.09.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:14:59 -0800 (PST)
From: sifat <hakim.shifat@gmail.com>
To: shuah@kernel.org
Cc: sifat <hakim.shifat@gmail.com>,
	linux-kselftest@vger.kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	workflows@vger.kernel.org
Subject: [PATCH] docs: kselftest: fix nanosleep test selector
Date: Thu, 31 Dec 2026 23:14:21 +0600
Message-ID: <20261231171422.41502-1-hakim.shifat@gmail.com>
X-Mailer: git-send-email 2.98.0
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
 
-- 
2.56.1

