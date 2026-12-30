Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639082;
	b=a/3AbgnkNp8dNqYs1q8mU3CIPnin42/9i4P9SyetQAf2ZPUFdIGO1p8hxv/hNdyYkpd1
	 UWvTShF3OIuUP/rLr5gbseGxssy16G5XfMGxhPPS3GxfmmiR39NQ/khQqnxfx26o+GWsE
	 IpzmXLnkMwIbIfT30MQbxGSXx5ix0Eb9fnKqqNONfQArYs9R9S0rdjqtSHx8u1T/PayTa
	 pIEDB01mktkFKPSR+Peotc8LzRlcTFjzKuLjX1rOXOM2yjygKeBmD3R6fo4+IErTT9afA
	 XDzEj+975UHrcp6YpxdgTkdc5suyHOh01Gdtv90TrzWLZXT23oiTF4TTi5gzJdxM4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XWv2mDN/kw8UeMkpsUoQbT04CMRMjocOgLcyc1IDzyU=;
	b=lyg4cdB1OiTh8lVoFtoXnwBLIKi12WZqnVCvDBy6jS7Yv5ZGxqeqeTF9ErdDNe8pMHH0
	 QOQSxAplSkPKmrh5veqOaPk0N4GyOpn5NyeaEgTTXm7YIhm4obWVYZV1/USvalTbh1DT0
	 vGiRF/U77bklCd8K4BBs2ZISGsZQg3j2FKnn6+J4SF/F29Y1H4YHpFzTLRz61nUk7PeDi
	 /a6jxxWje1x79SmsX693AUSLAnawsmwy7pwnEns4d2gaNGyO2mFSpyyWeHWpnNGHG4+0Q
	 /fCQ4SrKVecjnGpwBSof1zveSAh0B7nQgiK71iRrFoTppY+oZIr0awdVsF5Nr43rJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZQHhaR8;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3CA606A686
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3CA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZQHhaR8
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7215fde316dso3885356eaf.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 05:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639081; x=1799243881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWv2mDN/kw8UeMkpsUoQbT04CMRMjocOgLcyc1IDzyU=;
        b=iZQHhaR8Y02jkgKWhHe2mZ7cWI57N+1Wt/4mh1g4iGCCIr/UCIuwFqQblCBFp09+Zz
         Z6a/kG5zNh2i9M6gor7972i9jF+v7OFbc8BSZkqQPDrQoHXMoDu7oCzGqm3arh3j2esD
         2ZhFRQOilMJNhNGDKHvp/OVpBStIJdifuXTAOxjNJKOXw6OxSxkfnvIlksh/RQk08DTQ
         QKQe6oFI1fJ0gprEISJP1qRWvmJPXDSoH694VD0LIqJ7xiqsjWGw1gjAXa7kUh25DHzl
         i41vl6SCpMjA2Ij4JlbniV2eqKCF9gTYkqamkgMls9cFAVFHM3/kmMvexffbqDTn7nIC
         LGAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639081; x=1799243881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWv2mDN/kw8UeMkpsUoQbT04CMRMjocOgLcyc1IDzyU=;
        b=YBr6nu6kau2CSqxars3xi7cdCjpHVFNeAoFUId2cCR05IXsrpbaEZmFAoogbfwcC6L
         xKKcF6iO0bGTimjbrwVw9JqFe7rltI7wR1PONUBUacuuRRrshhvRxZWKnSlDjGQ5tHFC
         Datld3n5ate0NobzNht0pyjT+7hNIg7RILJCt4mDnhlVq65MsZR5pbale+1wcK8za0+I
         8qx5S2Qui30wziJQRiCJ+5ODIb2s5V+4KVCHzMYIgnqL/I5byuUgUwoxMgHMK8Q3bO8A
         DxMl7c8sipSOWPjuxv3uGaBdQThA4NHMseBhZR3MTNkRYPXe2a1VJOZfnhvJ48rZzB0+
         P+Sg==
X-Forwarded-Encrypted: i=1; AL+hErGlWVcew3aAl8qggMpSphbb5Z+PX/QTEk9Mxdpf9wwXP9n5ObO3oSOYNbuT+Shv5yGwo4WsBrcFFNKLzssberY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP6pi1VL1RI/LTO/FRn+pan28PEK/292FmNv6zh/BJxmAc6hkk
	yAlEk5LcoeY1ebs7b/T4fU5F/AnQJzbFS3gtbHPM7mD9Unspw3DI+QQ0
X-Gm-Gg: AZFdTZeFN7ulYRVJLYDDI4+Gi968Shka6R8jl2nMIenoxEWfLL607D2JvqvFizN2IEE
	eRzubPbew3I+tMMFohN9o4dhTphguua3Y2nIvUjos5aTkVCWxhtENczmMSz6soa6MP+qCgKBrF8
	XvBpYsLiY2BECn8WVEoBUYFSUn6cMnbfpd+QqeorP6X05Sm+1GhZbRFuBA+rZ0qUtiyOoBsIYPX
	UutCegABMayCM7q3w2qmgOzGzxXxeghKbSsTZmlE76f5AVrWqLgjIG3PCur+pzvqLsbphidnf4/
	yiR8mlWRp//2SS+eAKHBDwl5sB3MkFpOUEz47cZCOQHzDphxZihOTYs9twN6ndpmxGSyVpfL8mK
	ounVsLtbORVczfgTOJI1d3JqtjubMBT78jRg8flcI8AYBIrxQ0gjxeZTT1nGtL7QZBkk+V+jg7x
	TxcBcHX1qaEzKdUNDg2e1sEk4xZWMZ+xMFskasxfJ2UTxU2oolZoQU7rt6Cd7+f9MGLf6mdCA7F
	oI+bG5kW2nLRQ4BU4V9r0iZ/iFpnj4dVUYv9tfDAzrXSfxmCsnU1EqWYJDqabZKP2t/rBrObKnK
	7Vu8+lFnLC070gIGt7cek+fxFG2dxim38p0oUgN+JMPPgnXd+MMlONvEzUN8fQSoQJbn+5k0slc
	1Kr8VexercAiKHPKWcg==
X-Received: by 2002:a05:6820:c84:b0:72a:b3da:58f0 with SMTP id 006d021491bc7-73ac59045b2mr18945841eaf.32.1798639081221;
        Wed, 30 Dec 2026 05:58:01 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm26660576eaf.5.2026.12.30.05.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:57:59 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willy Tarreau <w@1wt.eu>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 4/5] tools/nolibc: skip whitespace before %% in sscanf()
Date: Wed, 30 Dec 2026 07:57:46 -0600
Message-ID: <20261230135747.406694-5-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230135747.406694-1-danishkhateeb03@gmail.com>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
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

sscanf() has to skip whitespace before %%, like before the other
conversions that nolibc supports. For those, strtoll() and friends
already do it.

Do it for all of them, so that sscanf() can also tell when only
whitespace is left.

Fixes: 22edf1f8d4dc ("tools/nolibc: add support for [v]sscanf()")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 tools/include/nolibc/stdio.h                 | 3 +++
 tools/testing/selftests/nolibc/nolibc-test.c | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/include/nolibc/stdio.h b/tools/include/nolibc/stdio.h
index 00a95a267d90..2614f9cfc3df 100644
--- a/tools/include/nolibc/stdio.h
+++ b/tools/include/nolibc/stdio.h
@@ -866,6 +866,9 @@ int vsscanf(const char *str, const char *format, va_list args)
 			lpref = 0;
 			format++;
 
+			while (isspace(*str))
+				str++;
+
 			if (*format == 'l') {
 				/* same as in printf() */
 				lpref = 1;
diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 6bbd042df432..0a7a717f13b4 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -2278,7 +2278,7 @@ static int test_scanf(void)
 		return __LINE__;
 
 	/* test literal percent */
-	if (sscanf("a%1", "a%%%d", &i) != 1)
+	if (sscanf("a %1", "a%%%d", &i) != 1)
 		return __LINE__;
 
 	if (i != 1)
-- 
2.56.1

