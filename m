Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527508;
	b=qSGSnf0fR+PizaZefXjMalRys2aM9DVoSZ2ZSs3abnazFyznxybzRfue/d0f7cmXtSrl
	 blVuwUV6Demb235qZmrP0Kmzta3Fq2x12rqU9QeQkV1cjRkJrwiW/EU4x8+Uu5FLqlrAD
	 r3WQNgZQaaeM5GWan7XznAzcpd8OXZOR38lhEx6e6Ac6k1NasWI/EV7DybfhEfXgST8ty
	 icuJKT0d14VxTyurLjUtRBsJaB76hINp9v3KDfJt/FnVPNApTEgHQMh+f2dw/xrk/h8st
	 Yozkm9Yb+IxiCFJ8u4g+5Z2Orwhp7Wu2p3oES1bLnQ9ZneJ7JhXya70FV7tDl/KeMBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
	b=TXlXEBYFXWgVm0FFnfgB/dkKHFbJA5vq5bNYPMIWeM15RYNZILMCKLzZOyyCw64W+yVB
	 2XXBYSumYWk8l3D9fAMOCssbt1YRAtCvUN/Bbn0xdzdzU+AiY/LXZAzPm1DTqKJ3SGuNZ
	 yeDw0MZXuOJbeiw1xpSxMQa6vkrQsl6uFdsGzjGJJ6HNdrjCYz7PQl77xqD7zDfrcbwwO
	 /ZNUxorksKAWSy3+WMrxfuJn0zQ/v61XbsoNCBII7SFLeeHRpcQ8ZWJKBxBrhxo7YLuwU
	 z10ngnFK9SaaZfWjc1GSPUEcyQ7RwIRmOp3LrshaM2Td/Ls8aaiJQJDSucwSUziyymA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XUSNV1e;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8D160A5BDF
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F8D160A5BDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XUSNV1e
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so582589f8f.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527507; x=1798132307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
        b=0XUSNV1erc11rBYUal0ObNxTa30d8NRYw30SisCxGlK2s2rExCqqt7Rl6tx2aENZG4
         WX2DXc6nmzybr5QXFdmXfY1J+s8u0rwXGpNPl03DdLdTYClr2FmOOUHV1E7KQswTDP/v
         Ppyww7twoGhy15bbckrNBTu4YfJSttzhKFDvFH+cTmGfH96D0s9d5iVzbHWuHbkAzZgv
         u1jtxEhQynBQzpLTPZUqQ5YNxg3RWqZzIKHOlnV6FieNuf9oO1GYifjVYY5UkemtlcBZ
         92Km51VlR75vylbFPtVtp47JKqv/9sp/vF7z3mP/JGU1P/G7YhISRet+rqCVMmbMNgvg
         jOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527507; x=1798132307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Ha35wBepZ+sgP84amq+onSSyd+vNRMQ8RL04BYpch0=;
        b=vOuH0mffg/SCnsUilI+bN4Md3e2v/4yVOTSQC/J22L0U2sTi2zbQ6/kBx+ag01h/Cf
         uLudBg2keJUhKAmHYyhj+am+/rbHykr6pwQg6AatKX4y8+/Q3DMqsc4Qd+w/kA347Ure
         I2n1RYbZIlFLhOn9ASgmjkMgey2uSQaSskq38KaXDyUkaoasJ2sSEC49H76sr/HinYeq
         vmg5PcaqsuKx8RDHbYovHc6X/LCnR0bmjznCZjLg4rKgVXwwEAjnaV+fj23tXpRIBSTy
         Muu9kzBKVlR76l30SQ0H1Pj4Hy7ZOHN1y4um/8lML/mx0rJSN54gM09qR8qMMF1U/77B
         6jog==
X-Forwarded-Encrypted: i=1; AL+hErHwXbs9bOLrrp5rMvASWWpAwZBeKnQ7pAaKw7ZKIViUD+OEpgF4WqlvI6LVhG5KdyJC7TYgZ64RQ9aQ5AAd0VA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkOTAT5vHC/Ocnyug7vBDz4prlKxU8u0a7OBpvL3e6xigcepnl
	dpo34hp0j9iHVCxMW0fWoYsQgDrtzSi6lLBRwkJU7D88XtL/ewuFnJm/
X-Gm-Gg: AZFdTZe3pKUxNmVVK/a8fueH8QwexnjVR+Ms+eaada19BiGt8SaP3Hcl2facWF43Y69
	J2WrfloJNs3JUfHGpBhDikI8ne9d04/N5rC2MUhhnXdqBAYa4euODlqVNvAGAkUjhO8Hp69rlA9
	z3dwyo1sKlvy/p+2AXrQWm0PLuT0LI+wqgGB3ha2uNdlpqfjBhKadcXzUfXfGZRMlx+9g5sfy7t
	4PMbyN3TaDEo1pw1bfUDMSS6PQ2+wG0AT/TuVJeTfvaliwnRVtn9Qd2jKQUKLKNPJEudncMv5+H
	+LL+qUkmfoceY5N7UWYgmDKs5zn5uY080FYoYcxpLyCscHGcAJNiM13o+sgde1UfElQ9PdmB1gh
	XO7OIFJu71Sdpb9dG1PPY/jlW6ZkHgwSsjvTK4Fzt48zwsETAcm/CTL21lu7drU9jdcuguvsjgr
	g3iFfNIIXpM5Yk4izNu4pnj2HE9i5uKYZbaumWQcjSlLOUukaIxWVbgAMYkome7/xxJLEQK1/rQ
	Jk0lsRZSG0hRkvU5FYGEyv6L/4cynLdP0afF3ovWWi7P5iO/MrDK06bxnOm5efvBkPX5dpohiEi
	HfoIemKL8kAoEaz4NoFrdcafgBCfyP7mk19ttQMAvdW+T6anFJSqI5UYDlg8kIgq2sp/e7p76rI
	=
X-Received: by 2002:a05:6000:644:b0:4ea:70cc:fbdb with SMTP id ffacd0b85a97d-4ec1e9f0900mr4284451f8f.52.1797527506732;
        Thu, 17 Dec 2026 09:11:46 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm14853636f8f.51.2026.12.17.09.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:46 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:03 +0100
Subject: [PATCH v3 13/27] selftests/landlock: Fix memory leak in
 audit_init_filter_exe()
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
Message-Id: <20261217-selftests-refactor-v3-13-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

audit_init_filter_exe() does not free the buffer returned by realpath(3)
when the path is too long.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index d428ce802f49..1e533b4e26db 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -507,8 +507,10 @@ static int audit_init_filter_exe(struct audit_filter *filter, const char *path)
 
 	/* No need for the terminating NULL byte. */
 	filter->exe_len = strlen(absolute_path);
-	if (filter->exe_len > sizeof(filter->exe))
+	if (filter->exe_len > sizeof(filter->exe)) {
+		free(absolute_path);
 		return -E2BIG;
+	}
 
 	memcpy(filter->exe, absolute_path, filter->exe_len);
 	free(absolute_path);

-- 
2.56.1

