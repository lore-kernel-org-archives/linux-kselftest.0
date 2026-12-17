Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527524;
	b=rhB2QCx9zaQmokBXM2ANv9ixE02hDUYoXOQWLK7cRTJmWrsNJijApyWuU20cbglovz3e
	 IAVJ87JOn3irmffERcz9hMO0VGOfKU4+G1AK8HUxs+XDu+wOPnh/cncnnwRPL1QwQqCfR
	 QX9WYSO836m1K/1DrAM6mpO0a2ZFERGwGoxm5aY0mLfQbmKzBLGDXPGMeUGkXtSBuWSD1
	 c19pH6bx6srHGjhFJVLMnx/Mf2wyxCrcNAiiXS8xWYEklXu0Ygw7ltr1bngq2nD9C+FP2
	 emz9G57VgiFCnhFc16NT2f2Yu5I7xTrO7wSIAp0hrpBD3GaMnHvZ5XriKg1UMTlWHiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Wd7bMT6fk7WCyq1GRjPWLX79/EihhMWsCAoRUfswi7Y=;
	b=cMrzGCrc6YNtWptdyoX4417HxGkLVmvM9zQSLy00ybkX8587jhrL1XsQk08bojv+Sehl
	 77cFHbwu5vGqWTRtVNt+aWSPomoWNjvf7f2Iccc/u4CgtgDXccTycUePBIg46RSXwJNCx
	 n2I17/oecXFcuEJNBlaYPCNyG7RFB4G5TUyjo9h9p12Wd8Cd1xr4Bg9o1JK9I7+nT79N1
	 BnOkVtCtOlWxfIy/FneClFlIYyFe6YS4/8CSFQ3UbgX0oEYRNJQaZQQSHd47V2wxtZOj/
	 cZeY15e9oZB51kqviBvo4jziw85RC3hZIf8dJK+OTUBzrzosorV9ZXksB7MSOAfKocg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4lnRUL1;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE410606B4F0
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE410606B4F0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4lnRUL1
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9834325e9.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527522; x=1798132322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wd7bMT6fk7WCyq1GRjPWLX79/EihhMWsCAoRUfswi7Y=;
        b=o4lnRUL1WvFQ/DvhmX8wjuCJ/0U7vsw4Uil2ocAm/p81AdJIPt7VZW5ItC2Z7nML6D
         tbmM1B8dnfMjA/9cc96/+QfQzE4Fxbf93pbbIX7Poe7JxfiJPQlE1e1xDNLODnhDklry
         A7R0AdYuf3p83eotF4grQ5La6w+4FovbtELaPLvs00T1QmWGnt8XzXousZQ75TXAoLcy
         d+2fS9ASAFG+kol/ATKZ49HkfwFpzZfuf4CTJuwlij0NUBPOg/wr4oX5ueaE9OhxC+nC
         qC8LNBmOQbNnlOj/hOnGV8q/zIje2sA6C89eICP4nhWOt68Ni4U7QpX+v2aXA3SBffEa
         YjkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527522; x=1798132322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wd7bMT6fk7WCyq1GRjPWLX79/EihhMWsCAoRUfswi7Y=;
        b=gWVmV2HfrIoQaFfhbMZgDQihGyLqRjq7pkQAij3QheWQHW9E4d1q7G7D5flNEYG896
         nO8JO9/zicjpL4NVwDIzJIBDUlhaspElQ2s+oataSAR74l3Wr7Vg9d4dRu57avvQ2q9r
         UL4L3ZL4t98KcIx3J1Gacfn4trK5qwc9GbHUhMZSt3Xar45lGGLGlh4X18e0HiQSiGuZ
         QD48lgyhuRwrOjonzd2ifkU43n3kGXpw2xg7kliGgs0r+KPasp9Ouk6K2SoClygVXOc3
         //ciVuPFF6i1ZR/vFLFn/JsknH4Il17rI8V6hzQcSL7Hp2IB6JXNOSI+AMGiE83NDZ2t
         0M1g==
X-Forwarded-Encrypted: i=1; AL+hErEHsZOmtx1tReedenUKrBlMuJNEsYHezgVCLOFflhzNe5UQ0u3iTS3+eyprsv5B1b0MUa896v2erX1T2FXh5Sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGk26oZb0mDnb9szOGyc9indApVmMSmAUqpg+st+n0oJsHFPRr
	VacgD11iAhysifQwb/KEm3Lg9S5QeAgbSkqZf8rKaRGu6BvtUrhrd0wX
X-Gm-Gg: AZFdTZdUvJyh/mAtFB9T/uAchTatuoQAB84CZwsU46yBbhePBUgGRzTjVJuZ4SUD4Ot
	uHi6Tx4on6fGJC2Up6VOKv+737/U0BvF4N32F+gyNNTkdRL9ViRPmrvgvixC2x5bNpiGnvASrWh
	9Sq5+1dreHmotAr/qmkE4dkIzb+Dz5nQGIVnTTKCA0FHWXRKGt63Imt6WJqndT8lV+ynRScgg5g
	PDRya9Jvl5ur3AWxaB4I+M6c7Jd+L4ZN+LdidmDreT4bCyz0X4ua+ub+h5ikdimv+N8KWWpsuya
	mvMc4P+pybZRHMhGDQ6M+ZS9D0n/LcOdsOiWgPCd+SzQ/BfqlV02m1NNYfaSn2OD88RJd8DvOGl
	MXbOyh7qivLamr5lMSZpjg63OmVf2CbuDjpOm7zeWLIuHpQm7VPoOeMOsi18PxudaEpZncvGUGk
	8y0f++UM9FZdynsF02moG3LVsrTMZcebCuWinre9ocx70sg/Ok6Pe4W4IPyq8z4BBohtFVTsm6G
	J9kTWxxJLZaiMivSsTJUXnftOxnACuvPN29lRDk4bLVNSmgCS/AjeNXj8FUMGvWDRFwLaWtDYUD
	1bcR/pJzJebDijQtg3OSK6oT4G9L6bzOtcmuX66mvbHzOyzbVh1nYB1Op6vqBrarEfsfaZhKGG9
	UJgM2Rj8ELMiFLDMYMcWEAA==
X-Received: by 2002:a05:600c:354c:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd9e0baca7mr48531675e9.18.1797527522159;
        Thu, 17 Dec 2026 09:12:02 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm145159425e9.6.2026.12.17.09.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:01 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:12 +0100
Subject: [PATCH v3 22/27] selftests/landlock: Fix messages and comments in
 helper programs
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
Message-Id: <20261217-selftests-refactor-v3-22-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

* sandbox-and-launch: Describe the actual argument order.
* sandbox-and-launch, wait-pipe, wait-pipe-sandbox: Report failed
  read(2) calls as read failures, not write failures.
* wait-pipe-sandbox: Terminate error messages with a newline, and fix
  comments naming "." instead of the opened "/".

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/sandbox-and-launch.c |  6 +++---
 tools/testing/selftests/landlock/wait-pipe-sandbox.c  | 16 ++++++++--------
 tools/testing/selftests/landlock/wait-pipe.c          |  2 +-
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/landlock/sandbox-and-launch.c b/tools/testing/selftests/landlock/sandbox-and-launch.c
index 3e32e1a51ac5..8b33ddadc63e 100644
--- a/tools/testing/selftests/landlock/sandbox-and-launch.c
+++ b/tools/testing/selftests/landlock/sandbox-and-launch.c
@@ -25,8 +25,8 @@ int main(int argc, char *argv[])
 	char buf;
 
 	/*
-	 * The first argument must be the file descriptor number of a pipe.
-	 * The second argument must be the program to execute.
+	 * The first argument must be the program to execute.  The second and
+	 * third arguments must be the file descriptor numbers of two pipes.
 	 */
 	if (argc != 4) {
 		fprintf(stderr, "Wrong number of arguments (not three)\n");
@@ -67,7 +67,7 @@ int main(int argc, char *argv[])
 
 	/* Waits for the parent to try to umount. */
 	if (read(pipe_parent, &buf, 1) != 1) {
-		perror("Failed to write to the third argument");
+		perror("Failed to read from the third argument");
 		return 1;
 	}
 
diff --git a/tools/testing/selftests/landlock/wait-pipe-sandbox.c b/tools/testing/selftests/landlock/wait-pipe-sandbox.c
index 87dbc9164430..dbc0c2747e9f 100644
--- a/tools/testing/selftests/landlock/wait-pipe-sandbox.c
+++ b/tools/testing/selftests/landlock/wait-pipe-sandbox.c
@@ -31,7 +31,7 @@ static int sync_with(int pipe_child, int pipe_parent)
 
 	/* Waits for the parent do its test. */
 	if (read(pipe_parent, &buf, 1) != 1) {
-		perror("Failed to write to the second argument");
+		perror("Failed to read from the second argument");
 		return 1;
 	}
 
@@ -65,7 +65,7 @@ int main(int argc, char *argv[])
 
 	/* Tries to send a signal, denied by layer1. */
 	if (!kill(getppid(), 0)) {
-		fprintf(stderr, "Successfully sent a signal to the parent");
+		fprintf(stderr, "Successfully sent a signal to the parent\n");
 		return 1;
 	}
 
@@ -88,13 +88,13 @@ int main(int argc, char *argv[])
 
 	/* Tries to send a signal, denied by layer1. */
 	if (!kill(getppid(), 0)) {
-		fprintf(stderr, "Successfully sent a signal to the parent");
+		fprintf(stderr, "Successfully sent a signal to the parent\n");
 		return 1;
 	}
 
-	/* Tries to open ., denied by layer2. */
+	/* Tries to open /, denied by layer2. */
 	if (open("/", O_RDONLY | O_DIRECTORY | O_CLOEXEC) >= 0) {
-		fprintf(stderr, "Successfully opened /");
+		fprintf(stderr, "Successfully opened /\n");
 		return 1;
 	}
 
@@ -115,15 +115,15 @@ int main(int argc, char *argv[])
 	}
 	close(ruleset_fd);
 
-	/* Tries to open ., denied by layer2. */
+	/* Tries to open /, denied by layer2. */
 	if (open("/", O_RDONLY | O_DIRECTORY | O_CLOEXEC) >= 0) {
-		fprintf(stderr, "Successfully opened /");
+		fprintf(stderr, "Successfully opened /\n");
 		return 1;
 	}
 
 	/* Tries to send a signal, denied by layer3. */
 	if (!kill(getppid(), 0)) {
-		fprintf(stderr, "Successfully sent a signal to the parent");
+		fprintf(stderr, "Successfully sent a signal to the parent\n");
 		return 1;
 	}
 
diff --git a/tools/testing/selftests/landlock/wait-pipe.c b/tools/testing/selftests/landlock/wait-pipe.c
index 0dbcd260a0fa..3cfa4dce5f35 100644
--- a/tools/testing/selftests/landlock/wait-pipe.c
+++ b/tools/testing/selftests/landlock/wait-pipe.c
@@ -34,7 +34,7 @@ int main(int argc, char *argv[])
 
 	/* Waits for the parent do its test. */
 	if (read(pipe_parent, &buf, 1) != 1) {
-		perror("Failed to write to the second argument");
+		perror("Failed to read from the second argument");
 		return 1;
 	}
 

-- 
2.56.1

