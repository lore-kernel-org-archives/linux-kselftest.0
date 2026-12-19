Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671894;
	b=dtHMpgmUs2hPbpRs8+MHu/YRtXlRcFGA78iuCqIKvWO7F052UqPsAzUYUOCKfZA+dbpZ
	 F7BbJVOGK+c/oONYrXb9j9VgLwtBbgcXoVB6NLn/rB/HIXdVfwSVqm5cmZgsM+V/lLBt8
	 cTfuqX09VvUYo1xDyoV3aDdDYkiyTMEIrBrqPJWZeErBKWyXzLqYak2iJQJPejD1BSrM9
	 8CQcnC7RR0cJVg/jPkqWYTr7E7VMDUMB3+pmxH+uXmLlu15FggZyq6thnjPCzmCuPKGiC
	 RKZPjTMUlZ30k7qOAE8s+FBkr9eWOQeRKdmxuWqcRHoKcq2MHbG5hlFaU2sANsndX5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671894;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AuTdCswRZGxWnNauwaExrUTXuXuWYHERoRo78SOvr0U=;
	b=QOQGoaTsqRL82XkdwQF2VUXH23R6zv4gWAdWSIbwqKgxI6lgmIsqGmCi3TzqXn9U7KUW
	 mW8COj5g/iqgoMeJ/+aLkz2OTTrU0mNw1YFNR8ccS2rDdL9tpMI6Jp6rQk1gvjD61TTZk
	 x+mCcrMnyz9zu6HzvzHiipW4YVo8FTxoBT7rM6b+wGtaq+9QPlyU/OMhrqWG1aRkOgg0t
	 JJqrH40Pmu/KgfRV/DayvMpC96J+mV6QGT3RvUxRLDmtQUZmDv8ADiat+hXVXS8+hx4vE
	 qfV9uUS9VQ5DubL+z5NE3h4M3gKDcykRofTis6EDTbSEPztgAJde99NIXquN6UTJo7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=kgwOSSS3;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170C6606A333;
	Sat, 19 Dec 2026 09:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170C6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=kgwOSSS3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797671885;
	bh=JimMwftUvXkrDBaGUVqLG3OCSmOC7qxrLHl6qmfowtI=;
	h=From:Subject:Date:To:Cc:From;
	b=kgwOSSS3dxDhK96YcSP0WcunXAMhA8V4tcKROPqqfw4AjlfpmWZt/5HEG91xFuuF/
	 gHuHhL67Z4ElPQaij/9W5ytQoIRpNMqoTlVLLXNNAxoEz/jKgsMDrN4+8RLyBDCh+g
	 5MCXIMgVABIOfTigYm+9oj/iCfoPElTfWlaksXqA=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH v2 0/5] selftests: vDSO: Fixes for alarmclocks
Date: Sat, 19 Dec 2026 10:17:38 +0100
Message-Id: <20261219-vdso-selftests-alarmtimer-v2-0-294747da23f0@weissschuh.net>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0K6dgxtI0RX3sOwKHRqx/BjOqVqC
 He34AVcvMWXvPe+RTAGQhaXYhEBEzFNYwZ1KETnzXhHIJtZqFJVUpUnSJYnYOxdRI4MpjdhiDR
 gAKNM7RDtOUfk/TOgo/f+fWt+zHP7wC5uh1vDE8cpfHZ5klvvH0+SUII1SkvtaqxafX0hMXPnZ
 38cMYpmXdcvgNudgdkAAAA=
X-Change-ID: 20261205-vdso-selftests-alarmtimer-a2a7feed9eed
To: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, Andrey Zakharov <dedemorow@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797671884; l=1436;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=JimMwftUvXkrDBaGUVqLG3OCSmOC7qxrLHl6qmfowtI=;
 b=oSkZJuRIMwt93rlSMgrMV/iJSKIXi0RAk2fi+er2uOC84Dz6bUd1FAc6eu9s5CLBswoaq4/2v
 y8l7Nv201rUAvjCu6e6Z0UdPUE7ITMBMDAUcAJQInX/zXVEUysF+X8O
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The selftests do not properly handle unavailable alarmclocks.
Fix these issues.

@tglx:
If you drop the alarmtimer vDSO patches completely I will resend the
series next cycle with these fixes folded in for better bisectability.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Changes in v2:
- Restore the inclusion of sys/syscall.h in vdso_test_abi.c.
(Sashiko points out some more issues, but these also exist in the
existing code. I plan to clean them up separately)
- Link to v1: https://patch.msgid.link/20261205-vdso-selftests-alarmtimer-v1-0-da2313f7e6b3@weissschuh.net

---
Thomas Weißschuh (5):
      selftests: vDSO: vdso_test_abi: Split out the alarm clock handling
      selftests: vDSO: vdso_test_abi: Handle unavailable alarmclocks in clock_gettime64()
      selftests: vDSO: vdso_test_abi: Drop the getres syscall comparisons
      selftests: vDSO: vdso_test_abi: Handle unavailable alarmclocks in clock_getres()
      selftests: vDSO: vdso_test_correctness: Add tests for clock_getres()

 tools/testing/selftests/vDSO/vdso_test_abi.c       |  91 ++++++----------
 .../testing/selftests/vDSO/vdso_test_correctness.c | 120 +++++++++++++++++++++
 2 files changed, 152 insertions(+), 59 deletions(-)
---
base-commit: 69488b11ba5f5dba30484b3b72f1c956199658e1
change-id: 20261205-vdso-selftests-alarmtimer-a2a7feed9eed

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

