Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527519;
	b=YS2qSjaXQXf6r+AiDJ3a6qnuvA3SIlYqEZ2SI3JYhn4f09vNC7ud/1DQte3H4FQWJBFs
	 AyhZEy7R4JIaH+bk6JShwW6pM9o9wgDsxoj5SzTKFH1qgRPuQpFFzwgCjLur+cxUB82Qn
	 2vqPTxIjYifpQpZObl78AGauieE+Z8TiyTfWwsRPOE4PfCTCdm70ZUxgr7g3FyxV3h/i7
	 6pRyGlJ8kammTXf/axOAUwErG7+80mPG9ozYAu7LkWLZqBhBu5RxVgqRNT6EUiyP/dhIP
	 BYM8byqfFSmUL2r82bnE7u7EfNfRDxTJqF8O8onf4oDUpu9Ardn39a7FTezLrPrCyRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
	b=jANRSdqPqTPeL15uWLnnnuAU+ee3msWu4cWdvT2tPUujsK2vFTuw/vsmexVQXEidrtzM
	 rJLGRghJ4tVhsLE/aDknlFKeWZ6YzWoVfsOiVk6HiOTtBainqVUmt+1zt5jPqgz8gqzCP
	 dwOK7OlSV4sGrXZwtXEGpzS83yqEjKNOSukbYj0m8SncAmAtdh0HOLutUGPdOv+Mrk/u2
	 N15zS2hHa4VghRq3wC5lmZDHuFapNCaCOSjsc/JkcfRZhHLHCpqIyMhblSLsjV8+XaH4v
	 xiFeaGNWBJYLNbEsUB7lu7KfsYhNl4Kxu0ax8WsNnolkbJYho+cw60VbwHkmjG1gQvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FK/h/k3g";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4057606B4DA
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4057606B4DA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FK/h/k3g
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso923814f8f.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527517; x=1798132317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
        b=FK/h/k3g14D7Q1o1JnYNhKH8ZT42pYWvhwsVLcPNlmeKheROo1FIqRz9QXvdzvlNwL
         23ucLbPKz6P/iM8evb4QVG0usNLeJU2pAvWLlv9uAAfeDaM+PTdDGGoGP3zNrsJOj8/q
         we3vl2x2HndEzxSS4EYtyPQ9EplpKRF0J4zHkB8ve247CK23HXioBsdYOiNcfyPkACqV
         zZXiPx68ECvgFlftUF2ZaTBfYk+GrdrjobDiJlSjeFZWC9tY2pBgV23BtW3P0GyknxmE
         ratmr7XpH2YYDR/G8S0tzcTWal3zVV1vWFXNwC2S4EtpbisF1J6iODIEYVG1i4e3mh2q
         /auA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527517; x=1798132317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
        b=ZxVFNwGdbhv2VP+g/Lj+r8fEXhbSG7U2DlZCLH8obsNJFURotIAe3psRtip967g75s
         jcwB7IQ1tRw789/5ZaZBx3C9bYD/s025maTOb6n5cQwKKbyNMjA0b2T9QCQ9xfHNPcpg
         cMzZL3YQRXlBDBlBz6FHZ+XvobmS++x47EUHVoKtgfrh9dpseGvI9jJvyGs0X63+lJTU
         5q6k+Yo8dQw2ANN2/316SesbwTwR3JFLyas837+tTU2ofqKCHiZejRooBCRUOsOvyVAm
         q/QkJun1y6qZFGTFpmJ5SfZ44pmmur5WWAu81FOyAVhItohU3qyBzF8SqmsUw192wYqR
         nbYQ==
X-Forwarded-Encrypted: i=1; AL+hErEK7rBje/1SRBW//c88hc1EziAdrbuft9AGMHHnrjqkEMvLE/AZpkJ0lbUk2bsqCXccX6D1EQnT4WzC1mmYQrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7uUv2ne3ggqPIDs8f2fAG6DLJVhaT1VGoRwIV37NYchohcEvR
	cMG9ubMX+XvJeXrA6kvWo7PxpUMFWhrINcT612s06F7Ay3XcmEvW4Vmd
X-Gm-Gg: AZFdTZcimC3UcJ0n/TCFWancruoWqgHGDeZpTjdYDW6ePV15MJyWy/s9Q/dm4uanou+
	xitlajRzj3VKq2BzYDP74YVARCItNC5pfraSDirs1lmcDcrkT0lcOLe/hw5pKbT0w9ocRSGScFc
	sISPSwj7fhfmD24Z2rE3NTs0pOGBQyJS3FY41LF9LwQgi2ewHEMxiAf/Gcbe6MKKeUhiQXLKdQw
	Y0uvGKTXjAZl2C++IhlfNvzOAtwR6MOI/+ZfuhnhEl6JbCzcK1FZYuyvmVRc1veLazZ5aAt77XL
	T8OwpNJplkQsg1/+WU4cnITKuxggcmihPZPkUTcwEjHlrdWD30Yasw7K1ySpKLJ6MqzAPKlQ1dH
	buc96JmE2Efm/BDVm3C+rsFrxRVqQiwo/cWyw9ERuqd9MS+wr8ILW5pl61Z/6KdC0alY+RfFRfj
	3SK0yQ7snCJDa7AGWm+lupVUBSdk/OQoAeJNsk9l6CTOeanes4d+8OjL06KV3fQLBxxGX2OhCBq
	SYMjrFe/KY0sJqkQLwQbEQVAiLSaLCUuM9IOYh93lxdZTVMpEx+h+vpIRIgQgv5spy9tJoqmUX6
	T55G10uCTuwbolWKzYXS9jLNsrxOYdM5XUkq2YA/WkjeCYEwW9DKmXYg69hLexmwMCa0ANJcHyU
	=
X-Received: by 2002:a05:6000:260f:b0:4eb:76c1:6857 with SMTP id ffacd0b85a97d-4eb852d63b4mr8379909f8f.23.1797527516992;
        Thu, 17 Dec 2026 09:11:56 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm15469485f8f.4.2026.12.17.09.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:56 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:09 +0100
Subject: [PATCH v3 19/27] selftests/landlock: Fix off-by-one in
 regex_escape()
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
Message-Id: <20261217-selftests-refactor-v3-19-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

The final check in regex_escape() was off by one byte
and should require one byte less to put the NUL byte.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index d96c1e2604df..c52bce357afb 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -309,7 +309,7 @@ static __maybe_unused ssize_t regex_escape(const char *const src, char *dst,
 			*d++ = *s;
 		}
 	}
-	if (d >= dst + dst_size - 1)
+	if (d >= dst + dst_size)
 		goto err_nomem;
 
 	*d = '\0';

-- 
2.56.1

