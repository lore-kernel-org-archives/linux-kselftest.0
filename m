Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954071;
	b=mXNx2FKzE40iMaCIA/aRHWu20EKwDtK5r1KwP4+GP7K6PeHTDzP8J8dIWg7zq1l052Ks
	 Azr4nX9RrlKH9wW/upPZrmr+gzcO6xFcZ6pSuhsmSEWsqr0IqeTmVR0Cc04xHmil4Moig
	 qktN6ZJAR3bUl5oRdRb+88m8aSWuysccXqg8sdeh/S1vXSK08JApqjHmcWeVGIWptroR0
	 6sH51u1tYTcAcAVXF4id3aOocL6pknoynbY2jfwpEDi+UY4zFEVhWBxWN5TrsNPompu29
	 r0tNxMet0iWFOLy5di7mGzcCw9G63639E25VjMMS8i1Zmrr8tTpkthsvWLUE+VvFImQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=piIbmI3jgToC5CtG93jbm4ObMYyHp5XOBC963o4jssM=;
	b=YFtdPFVLIitHQkN21bU4BwUuxjNMUjs07QaJPsvoONZoTBHu5sgpC/wYDC7kNXbtxVqc
	 V0k3y9Cn2kUG3UruY47ZclmtnUZybeMd287W9VKe2eFz+qpEOfa5WP4Z7bK6FEYxQHzfw
	 ivfx6mS+QMmsvBm+n82uwYhe92aQ21iPXkrLZiVckz+S71M+Yv66V7yY8zZcscq+SrqJm
	 VcvSio0AXhSDcY7fTrW07DmgfCPn9hi3sRK/qp8WRIB2cKT45dzlzUWRhTp+ra0e96d+v
	 56xyczKSbGB41SV6aFqkYQkIqtyAjVynZo0DU0KwAKaHXQszMJTqnOlXYjmTKjCcJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqvb648I;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5106606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 15:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5106606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqvb648I
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7264275e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 07:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797954069; x=1798558869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=piIbmI3jgToC5CtG93jbm4ObMYyHp5XOBC963o4jssM=;
        b=rqvb648IiTlfo7VpfCzZGghQUsf2xsXsXoIJziaU/7ns1ayQsfBjplY4WWgJnEj+UE
         Zg/BpaHZYfJ93B+IhoOQPbehCP2DtmEXP9fHRtYKPnM9prDgVEv+rRYmXAFuHARf2Iyf
         +rp6Bz0CRrotY5HcLeSSMyVhYjklkjoqGZBzirmg9sRqZn1y6uZHHEAQJy33c6aU6UUd
         nLmpGQVO8CkWoGvKFcWKhdqpu/wIXspHKGiEk1tqFjovBGsx2ba6fQEzcNSvPyOGPCHz
         PerihnLgzBIbsKICqPjcNftFlYSnzARf2GNRxdSIo7T7frScT4VYEcor4p8uCJ6WX2mg
         M44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954069; x=1798558869;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=piIbmI3jgToC5CtG93jbm4ObMYyHp5XOBC963o4jssM=;
        b=Qfxi1tlf5Tod3vhct+ZlQqKv6MuMNCTNBjYImQe+CHD9iwBZcmCBrIRWIibv08P25f
         2cj484UEsGQ5+giwWI1DOsYwa4cpjlzEL+LsQdrdHEB3iV8QxhYMK5hAxMptNKFpgjm2
         xZGEh4cCx65mcOL0O0zUKHaIZB8ioveErIeUr+VQRWAHP+/JnFQHiwVKNwpR+o25XdUS
         6Ai19nOZ2UzEvHq806YVAhD8p0CxCzZKRprvl1skiX7s06tUW2Fc9aq6bJnkghRh5F4o
         A+1scqLg+ETXCefa8mklT6eOhdAgFtj9/yZ6rgzswD3osFHBLxdityvpqyPoS60Rcstd
         EmgA==
X-Gm-Message-State: AB4q+uEpGj0Ae4+mlIdFt5AhTVVyq2W3lUiI2PQS13ODzWwymIBvy2rv
	RkAZ6aQoWichTXWj7FnScLLafgpUDRt8WMkyklLO78qp13G3TQHAVMJk
X-Gm-Gg: AZFdTZfKpLODS/jD3s46xD4qbc2OTjtCT72FOju+a1Dbh9joZhsdm0cu8csQHwUV3vy
	Xe2zLX8hllvmCWNxGl/woTlXM9KTFQPyeiabWX8N9v273vm79TZ3z0pEdaaKFnG/puOyUje7oVW
	5PinneV1TrncXZDAt2T46+tTXHFXH62faislzsY4dBr+YfH4Jx4T9jsojYlP/O4X0sRq/i3IUMT
	eGUyE7SNCzwhrpp0d05R4hMeAUtVPInWtBmLNlLaE8YK1QYlSbVf4f2IKfVLPS1dz9+Uzm6pVcT
	6TCuNO8qTHRQ3kF7v7CMv8M4BncqCtFyHnEoZLVTeo7VH460Z0BwrruQivF7JoukVHRHTKE962Q
	tl6PMXrPZbh5yAW0Z4JeA6R+tD+OkucBzSR3NW27wqmkq4Kq6ytWebdB4bSeVnObdiDH4CMPMcp
	rrbKa81EO+CYH1hncI7G8WxAMpiWuoIv1EDZ/qNMYu/Ocy3VeELP+Y+0if2vkMCrOfxDWrbwfW9
	pEE0xUPVkhTagyHz1IB6xUk2S/grUBcE7yMseawhSko7+BoSsvO/0mRn2foSrKY+cPd0nRbmhmF
	hPAviSN0i2KI+r7kHbebsepLSgy/JKz1o+ZLHfyFVQJ6x5r3NSgk6dc332NwI4HuIJtB5wnTGgc
	YjHjNmHB7SODJZYcA43AdJdnctlIlmU6f
X-Received: by 2002:a05:600c:4e86:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bdcf8cf3admr52408515e9.18.1797954069223;
        Tue, 22 Dec 2026 07:41:09 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm193398005e9.1.2026.12.22.07.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:41:08 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/rseq: slice_test: use %lu format specifier for unsigned long
Date: Tue, 22 Dec 2026 16:41:00 +0100
Message-ID: <20261222154100.65360-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Use %12lu instead of %12ld when printing unsigned long statistics

counters in slice_test.c to fix format specifier mismatches reported

by cppcheck.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/rseq/slice_test.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/rseq/slice_test.c b/tools/testing/selftests/rseq/slice_test.c
index e402d4440b..e442ffc635 100644
--- a/tools/testing/selftests/rseq/slice_test.c
+++ b/tools/testing/selftests/rseq/slice_test.c
@@ -210,12 +210,12 @@ TEST_F(slice_ext, slice_test)
 		clock_gettime(CLOCK_MONOTONIC, &ts_now);
 	} while (!elapsed(&ts_start, &ts_now, variant->total_nsecs));
 
-	printf("# Total     %12ld\n", total);
-	printf("# Success   %12ld\n", success);
-	printf("# Yielded   %12ld\n", yielded);
-	printf("# Aborted   %12ld\n", aborted);
-	printf("# Scheduled %12ld\n", scheduled);
-	printf("# Raced     %12ld\n", raced);
+	printf("# Total     %12lu\n", total);
+	printf("# Success   %12lu\n", success);
+	printf("# Yielded   %12lu\n", yielded);
+	printf("# Aborted   %12lu\n", aborted);
+	printf("# Scheduled %12lu\n", scheduled);
+	printf("# Raced     %12lu\n", raced);
 }
 
 TEST_HARNESS_MAIN
-- 
2.53.0

