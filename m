Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290045;
	b=t1RLwBZhTgkk3nag2JckEbLAV+MMxN91nGT+xL/xhRN3SWe9+PIIv9TtgsBdo7URfYfv
	 uPGbFTRnkUCq6EboXO+U35E66YwyIamzDR0h5PeUDK5Np/HD/EVTbv4FWAsExddLkabUn
	 yy+dFMjtCtlDwZec3rduW0vOozzlm9PuihLELVdr4+9R0ryn0H7g0kh8kd6YGpvrDGDyH
	 HsnPY4XcP8Zp3p4rh2sJ84JuXEHUMpXZn0BSj3MyjoIsjrjjeALK7FZsn5X53ztNQCmml
	 yoCoha48Vk8dQ76rypaqIItx2qJkLRgttxO9T5y9nsFKBkib1PESK7eidM+CATP6qWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
	b=Y9UPOXu1eeIIwyXlKEM3RbHiZT9c7oGwixoPA+K1YAtLEwsop29Z2tffBA0JASbALsMz
	 a7s8e+zmGbwua/dET4kjN1ndA5AgZnlgKORehBFfMWp9a8bLgrBdnHlymqhqFN77osghF
	 +dLsq33Q0mQ36w7HyavHX1AirXgyFreFs2fvH6Pc17D3m74unY5GEJjU8xu7fL8YNTSJ3
	 oB6U3gkHma8a2Tgakd8S/XyK/cg/Hsn2xtE2WdJDABEQylYOCIcgyc6EjYMxP8mXFUwAk
	 c6AHn5mxIF8t3k/6sMw1tUrRNWXQPPGMOHVbExqdq/Nt4wNHZIlrrKKP+Ur0Yj3yo5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ierRgFYk;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEEA606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 13:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ierRgFYk
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7656669f6so23084275ad.3
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 05:00:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798290044; x=1798894844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
        b=ierRgFYkgcmRPSPZGHql1+SljnPh7aobj6NTJjuKXSgQ903nTs8Msiji2skZnx6M2G
         NdTEvcQtGirHec+aSIvJz9c6HT5D5N8qRRSf0x7rBSDF+et4yGOnxG4yL8s2k3BipyZm
         n2vZWMjh5GXXZrDYMP1Ng80h7Y/2j6TiA1+ugOFOwwcNPTK6qfRHmPRX+bKCbVdr+Rxm
         dBKjVSNBjj68CX4dWz0uD2agZlMha1iMusUfI5Srx397QbDnRiyd99SehqamDLOTprm0
         kmvg8cY1nGi6+emJLt5/GYhboPd089ka5+jxSc/KIigGU1b//ilmcaZvRFSbfo81cSSj
         8mPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798290044; x=1798894844;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y4aN7jrO33G/918bhMhGCareyKXNX8q7XwsvIbIoXkY=;
        b=VrBAJinzDd2XB+533wzUh8zDVkhBPWoAfPkkumi8jmr2Pi69FrLM9L3zE3OfVWcvDU
         dI5WfThfu/emMAb53PYZ4gFnFleWRvAr9imJqRQ7Q07bP1K2kmFcBdQudjwy2KCc8xCf
         daSAlXTcY2X23Ar422C4Yvt9P0bHL4DN/m4snMbynr/RuuaMbPvbat0zmmlm3J5vTBsc
         Mwtd9mbtQMRSgtY3WXYAJ2Q2RrlIzV7Vu+Nv51GhTvDLkNvDlDs7nle4n8JvZP0KwQ1g
         LWL1hGCrNtkIWxZJ9HwwdOT3iITSfRaXk+QMVY/BB0z8ipIfhWcdcdlOM2n/miK9ZGVv
         w1eg==
X-Forwarded-Encrypted: i=1; AL+hErEYbu9UfBEMPQ6K4/E3piiL5emzXxMVzki1OGRPy8GxM9BAOMTf+SeP7BecgGhlyJUhEPko9JnUKYQ3Z8KMch4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+P2WlyweAyUp0FytgUSE96MtzZZg+YngKPZ1yoNH0MtJxae3J
	r6aQOznv0LYBI0OxkKA230c783NX6KrTJiKtsNabPdSHLRHmtFbVpPSg
X-Gm-Gg: AZFdTZcCN3tB7zIJZrVp9d2yXTV2xRZHjKTvEpqP6zb7gWuQJrafD++y2pEmvaHkGKI
	OcCAD/b/fgPVj4EFt8Bzm3/xk+x1LNDgXPvNsX5oCpyXvISCexatUyihEgzKuvX7V2bsqK2AEg6
	Nmal6VxrZnFEQZV9jLWRZPXjSVqHWUeh/w/BFokSJ4Lk4Cc34oleDRFF9+J3CiBq23pDPb8FgYV
	btgEqazk5VYs1rV3QU0bXu5LxjpOLuIazSA/PTDccUajjWse6xdAeeFrgd8ov5lUOxZsjaSJGGz
	HsKDHMtiUqruv9rtrXtvONW045R62bz1nBsgMERs/6uxEPHfXiM6H4t013CCebCW9p0Vx8fK48z
	yaEXCoI7GgWzzmYPZpWLbTadrDa3bGE0ASftCIySp1z8W20pFnVFeWa9XrfYnLgnMPW0IaCagxn
	6AobiCEVvb7V/OzCvwmqnChY6kGVwLSPkUETZiIc84unyYGqtk8BIDovA7/2NyXdwF1WfPw/+8Y
	QJtj5InJOuL0nM4H1ToTtePJYEwErB3gVedXfzVG5ntJput2pUb9QqagJeae6vBvUlgMZptgmhO
	E5QjGTRDbn7QWgLFfH5NTyivG7/dQhtjO8RIZw084fsjZpaStNCN5R3TeOo=
X-Received: by 2002:a17:902:fc86:b0:2f7:4ed9:3bbb with SMTP id d9443c01a7336-2f772110a99mr95336015ad.4.1798290044228;
        Sat, 26 Dec 2026 05:00:44 -0800 (PST)
Received: from [192.168.1.199] ([129.225.233.215])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm148431775ad.60.2026.12.26.05.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:00:43 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>, David Gow <david@davidgow.net>, Rae Moar <raemoar63@gmail.com>, linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, linux-kernel@vger.kernel.org
Subject: [PATCH] lib/tests: string_helpers: Test sysfs string matching
 boundaries
Date: Sat, 26 Dec 2026 21:00:19 +0800
Message-ID: <179829001994.15208.2866272516152050934@gmail.com>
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

Exercise the sysfs comparison through sysfs_match_string() with one
and two trailing newlines. Check both sides of the explicit count
boundary with __sysfs_match_string().

Place a valid entry after a NULL in the same array so an implementation
that skips the terminator can be distinguished from one that stops there.

Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: OpenAI Codex helped draft the test and run validation.

 lib/tests/string_helpers_kunit.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/lib/tests/string_helpers_kunit.c b/lib/tests/string_helpers_kunit.c
index 9fbe91079..fc1e3ff58 100644
--- a/lib/tests/string_helpers_kunit.c
+++ b/lib/tests/string_helpers_kunit.c
@@ -8,11 +8,13 @@
 
 #include <linux/array_size.h>
 #include <linux/bug.h>
+#include <linux/errno.h>
 #include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/sprintf.h>
+#include <linux/string.h>
 #include <linux/string_helpers.h>
 #include <linux/types.h>
 
@@ -621,11 +623,25 @@ static void test_escape(struct kunit *test)
 		test_string_escape(test, "escape 1", escape1, i, TEST_STRING_2_DICT_1);
 }
 
+static void test_sysfs_match_string(struct kunit *test)
+{
+	static const char * const names[] = { "red", "blue", NULL, "green" };
+
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "blue\n"), 1);
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "blue\n\n"), -EINVAL);
+
+	/* Neither the explicit count nor the first NULL may be crossed. */
+	KUNIT_EXPECT_EQ(test, __sysfs_match_string(names, 1, "blue"), -EINVAL);
+	KUNIT_EXPECT_EQ(test, __sysfs_match_string(names, 2, "blue"), 1);
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "green"), -EINVAL);
+}
+
 static struct kunit_case string_helpers_test_cases[] = {
 	KUNIT_CASE(test_get_size),
 	KUNIT_CASE(test_upper_lower),
 	KUNIT_CASE(test_unescape),
 	KUNIT_CASE(test_escape),
+	KUNIT_CASE(test_sysfs_match_string),
 	{}
 };
 
