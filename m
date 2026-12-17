Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527499;
	b=xDn165AskPbVEoOvIRHLxPRH8PE98lVvJlp61Hbh57PrAJE0SbkV1d2/hZLSIiG//1fx
	 W1sxMhNKeEG4yPV89TvAMRpzHr+1P7+sycB8AFVn2ZztF2JEmwgLA0FvM5F1aVd0FbVHH
	 jFFw9YPIa2F6uIzoDDh8zZ2eZLSEiBmrGvxHMvVCtFZn5LI+ZPJia3jrpg9cD/HwD6KG7
	 eNRIUPA1kgsbZIqa7GyKwwlqo0A3LyKZCvm1Sog807/NMz1ecIfqqCmOqkTy3b4kqrHgy
	 BdIIjodQYo9bbQ4m9k3bR6JuosTOcVTyNTwFAHnCEK1pbM/IAVGUgtQMJoD0LFMaF1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=r+BsOqRys5LVPJlz2tO4PgsFEz674R5ziGGHaL6RSgs=;
	b=pXH/WAPCDaEtktoj366g1P3ym/L5fa3Ne64k/mHNrIQtTh2zV3nnvRMGWoRHfiuD3x6M
	 qby6V5goMRZJ34Vk4SbfCL+Udw8QAtMneVNJYGzyqV2Nd+/Ng5+eexFw0nYaHtanygUkJ
	 BKtHq7XQPlu16AhptZ+UMd7nru+96oYXPoyYQV6I7mlOMWtAjDU3+JxMcvzdh9NQS2GnB
	 l9bbixzKVbA0QSDqr8LvXA81CRrrE5SuSFNR6X3EfLGfEsbBe+LYsgAoFp7MrIl/isWal
	 UzYhXkcqlmFneRwhUT+/k3ZaWpQAvm9j6ztLRBdfs7POzGmqv562IPTMOO2tM9llTDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxXwDBTe;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D1160A263B
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D1160A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxXwDBTe
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so666681f8f.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527497; x=1798132297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+BsOqRys5LVPJlz2tO4PgsFEz674R5ziGGHaL6RSgs=;
        b=FxXwDBTeLFA0GewqK/ct4jWjEUV7S1j/2mHmbxHAUTDHln7Fr71mL9d8M2Q7oTZ+bG
         B4KypsPB+08f4OmHZsYkILZygZbbzmIpGaYBhKt+HpaUCa0eMV0noAdUEFgPBEj6FOTa
         BLDTiVsWdCscCh9HRInoOUz4Da+cRr+7gc6dOwode9ScvN/0dp7zgmUFowUUxqVQncuS
         idLk0TQJAdJK+b/WZNgI65GPNp3JlVWVySC+oDA6cOGD2t98IAv/H2ayAiIIE2fF5WVs
         R5PhdY1zUufY3eVyZg3mxLe4vPi7mRUCyMU+PCrqqVR0Bm/8/zysa6U+GC1nl6oukMOD
         NJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527497; x=1798132297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+BsOqRys5LVPJlz2tO4PgsFEz674R5ziGGHaL6RSgs=;
        b=hCps/d/UUcTL51QXsLgucScHNKDopVaM3Q8QvwgTXVZ6KRXbF395DN6fKK8xYAzSAm
         /Edwfrpnk46fgEIMB0iljYvU3/mAvgUa6cZ4n/zf0i5nKyvkEqsYrrTubDjuvkrjbPDb
         w8H5EaKMxNxaqjVVddmSx6yvZLSnBlWWMng4W+olXxflt4FibF6PI7gRnuXVWNVgg4E6
         wLGHPEc/1wmkEm4332NvtGHIi7t2HlMBx41i3xGvoUH0Z1r/TwuOMAWuMOqmahBx/4wT
         bfOM3X4EU0uozm7qSNlnfhI8l7VEj0ySNF8kKvRWsbPWi+/6cRONUU1sEEpd+ZBN3ubi
         Z0NQ==
X-Forwarded-Encrypted: i=1; AL+hErHKdpaP1DwJPXIyW/A/Ao1xBLrcHHWV70DWUTElGpWs61aQYl8aL4OoN7LOsJRTTDd7jr4Qba0NrBGvlWjAH9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvvlkRV3651WXbKbjfnK0VNgu33hEf4CKPYuc4aU7GQFvxD20l
	S+pr1oVHBbNAirtMOrbSQnAFcabFApVKzrLC/SyNNruyPlhXKl9GFlz8
X-Gm-Gg: AZFdTZccabBPqY7C05gtQDoBZXHEJawrpnHfg9VKm9K/iUtgYPbDs71N4xpaYhevbD+
	I6WvYHrrICcdhpcZLep/coi5zBelsb8n5DRsed/zs3xSBt6mWamVEx8iQXkYRRvlerZO6JLD1Rs
	wLJ/Ju7U/+6+E/NS7VAOloLm/2LNkIlfylG+4bVBWmX/8t1pCpRlxVM8xZrmkNT8GF3+LOY5biJ
	iaeE+a8SmsikMT9BEyuDAb58UXoqTz5pB4uKbrKA2wnZARJ0Z25ws0ECIQlS8CqLjMDjpaNkRXN
	S43AgzcLXhuJKek7fBMjCLUQLOvojUvPiy2grRr+g30VNb7TKttoKQ7lQK43gYnFomIMYrJsRwS
	YjQTNF/FCsaF//dZoRynkMduIqKzgHgOZXfEB4YYZt0+/eSUNlS+IqrxZ4Pdb3IqMIVceyklj9X
	keaiFfb1LAG4amkXhbSdwHIhc4Cr7azMyRhOn4D8i+H44Uzv9KXEaOhz/gLoaxI+ek/kiP9GU0C
	UkqNsLBP64FGttVOFvPr7Ep5xv05caRpqRPbIlnSB/NhakhQ7jukZmLJ2H9Kc35jX/BVfZjtJvp
	PLiut0vX6jv1/CrhCf7+HLA//YP7se1pocqWUPyTeqtLqhsgiel2pwZVbzzVh1bckprEvdBksd4
	=
X-Received: by 2002:a05:6000:2990:10b0:492:a72:9303 with SMTP id ffacd0b85a97d-4ec1cdfa41cmr3729010f8f.22.1797527497251;
        Thu, 17 Dec 2026 09:11:37 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm3280160f8f.6.2026.12.17.09.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:37 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:58 +0100
Subject: [PATCH v3 08/27] selftests/landlock: Handle a missing control
 message in recv_fd()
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
Message-Id: <20261217-selftests-refactor-v3-8-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

CMSG_FIRSTHDR() returns NULL when recvmsg(2) did not receive any
ancillary data, e.g. when the peer closed the socket without sending an
FD.  recv_fd() dereferences the result unconditionally and crashes
instead of returning an error.

Return -EIO in that case.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index a6fdfb422fad..28375d0383d5 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -173,7 +173,7 @@ static int __maybe_unused recv_fd(int usock)
 		return -errno;
 
 	cmsg = CMSG_FIRSTHDR(&msg);
-	if (cmsg->cmsg_len != CMSG_LEN(sizeof(fd_rx)))
+	if (!cmsg || cmsg->cmsg_len != CMSG_LEN(sizeof(fd_rx)))
 		return -EIO;
 
 	memcpy(&fd_rx, CMSG_DATA(cmsg), sizeof(fd_rx));

-- 
2.56.1

