Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951457;
	b=Kb+QOOSCnw69k6jhubmByzksiRQhefSbXyCG3vNDJeEQmkUkoFWP+Gtfjb4Ir7jw3FFj
	 NYbbay33nC8Jg3MADiBYIbZchwkYs/RKLMJ1/JcjT4wOldnTrxFkEV12T0ttVJ6Ii3Ge4
	 W5F0LcJjAgUlRUqO+AIgGq3XXT2Qix5saLKPHIsbGbFvDli/au4GXmHfHqxT9z9eg7Xs7
	 a/jPNGpcMad53Otgu0tCh4j8d4rV9hWNJKV73GhpN/buXnOsp+mO/4qMBMMNGrFqw1t//
	 CHJ6GzddVRwFivmJlpj2vcHumryZXxeVzzhJ9He/jaqoyONskbFxY5ykcfWWC0QiDXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1tRkECZUz3XzOsKvQ3yDHFquNj2l6g+I+KMvS/rP/vg=;
	b=v3JkTeJJHxwdnaCilPufK2a9IQndEO2G+BWHoEAqa7sGNd2zKRv7T630RYe0WYgvJiyJ
	 7YIWygxUZ7+GV06bUZbif483NIgKgi1BsxPd3i2R3UbXHU7if/tQoN5IYcmE7CsJxdRX2
	 gZH6wQ3ofGLdJMjea2g1N4Mu/qcvWyDVbpAefVZsiLK0zkiuYjZAAPn/rtgzZO1YpZPR3
	 pJAzUL/bCgDCsmpd+VF/7qIjZWiAYfjXtyhxOdBiDpul7ISME84Y46h+sCwazAJfhe7Eo
	 2jM8+faSn6eOYvo/nVPuZqHbWHJTUZNeJjf+NkTxpDvowR3LhZxZuSDpZzQdUA2Es+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKjJri+D;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75141606A334
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 14:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75141606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKjJri+D
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso760889f8f.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951455; x=1798556255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tRkECZUz3XzOsKvQ3yDHFquNj2l6g+I+KMvS/rP/vg=;
        b=rKjJri+DMyxBZb5hrYFsBcppQwQRt8LWYeDB9/R9mH6mvob7YPhJmvcFO1J3xrQO1z
         4bPP7sHQMPxyQv05nhEBk2u9XJEjyQEuQ9ZprRrp/WOwS1fCbUqkCbyzC93pIcimAMtC
         oZjYR/APv7z7a5If38HGZSHXOs77G0pPsEenLme4E1qgP50zcg80L58UyrfQpQeFm8Aa
         8OtTCeJ18uqIRoHzOthssFO8C2bIf5Hp+T0bbrP7n4wcLeE8DzhGeI0D/VJmd4G8cVYq
         1mMW+U7RVSE3Vo12JpAGwfcmbPPDDv0pqFzBgitofPkwqXoh4AoeekYN8eNjadEwSJo/
         z3kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951455; x=1798556255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tRkECZUz3XzOsKvQ3yDHFquNj2l6g+I+KMvS/rP/vg=;
        b=tO6gsTzo0xFbKfIga+8nrjeEj5fZW6Xrd3y2Vk3HxHxSHKw2R08dfOJ1ypz4JwcrZz
         xVFyCOk9807GVTm5+5RAl02PmPMG81oDwPYxZB/rQgj8J+eiVyYyZPMPAY9HT7CbFIer
         35pkSurBYktdh2DCFHbYMD8mzANyIopmc0XvapwufimntPCN2vxNqnU1dW5a5P3JxHkH
         93M4/X5zKQNF3gKZCJ/gYp9tOwLf/Z8QQyt1fE8RtfMgS3Ng0IPbNXb2vMKNiSwwZDp7
         T7HHrTDy4HoQA1Im0IZ/+fwrR05lxGPjWqkgt1MSDC0BDs4QL0rdGoPqXS7V6rzRPyn8
         jNhA==
X-Forwarded-Encrypted: i=1; AL+hErFrcFQYGokgdsPDjo3Tgwmov/bJ2D8yQL8wiUDlZnGTH+CfbuDlybibG8kUXjI6sfca8KlP2wN1NDU7dis7y0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY4CHchE2wLn3gGygK+5I8vEREBdSTtYJbfCrfvgbz3FUxpC9h
	cCqS45O8gi5cPUjkS4tnhxA6/OyalOoF5WecjLiEVRdVuSnUwZNS+Jf8
X-Gm-Gg: AZFdTZdILuiRD03nzCcxEhjH/QC5O2mYEtMsbUOTsDdzFo7u5WZNY841lIDEPfEu+L7
	jRL18ufCa/6PuTdBOaReppxyPBZbpYF6ctIG31Sx0pYtdtsvKAG1bFlMSwi8ydOrcGPMGoZzgz1
	sna1lTCMLoETuUMvbQAqZRx6qWsGgRHr/OCqWuaUVZHGOxu1gB060cet2HdicTm82d23MAjeYdM
	S3DjDplGRwuekVmCk2XDyMO4hM6WIgjw9lwL6KyHYqYQRmKvbfEzJkPu1KYFko7gUF5Pi+JESFS
	1JNUFyc8H3kg1Cfbt4bBhJxDuuUayqYAj8PHjOEWibSaDkfBjZw+dXMQ+7yx05AnDVNvCc5IEfg
	E8DG40YVOuFRhcjTxcHqvTO10HJas50a445ZElw/2dxlmoloCCwHLPtvmFYwLExP5AzJymqG2zp
	B2j9PybqgVqBX8nU8JymqTYiUqvedetkhQqskXogmeWelqYGYLrJyWL576BmZi3u+Ie9ZDJ5hxG
	NaEnGsm9hyCxCpX+H4aIDp3iRKyVCOK2gGJ1jzeYlOBzdgdGlPYL036hG7dbgtHpvfQjOnFfX3g
	/wU3m15HmxLTMbUa4g/RnpOHpZ0ux41phDf2f4mCUX00wYTjdVlGeK1XxuGPP4u3cXeys9E0ogY
	YVuy1Cz4zEz/FqtvWpNOVmVOkgkB2lUH8
X-Received: by 2002:adf:e00e:0:10b0:4ef:bba2:dac5 with SMTP id ffacd0b85a97d-4eff7a2edbbmr5017774f8f.14.1797951454662;
        Tue, 22 Dec 2026 06:57:34 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm20203624f8f.24.2026.12.22.06.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:57:34 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/timers: rtcpie: use %lu format specifier for unsigned long
Date: Tue, 22 Dec 2026 15:57:29 +0100
Message-ID: <20261222145729.64684-1-lorenz.b.barta@gmail.com>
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

Use %lu instead of %ld when printing
unsigned long values (old_pie_rate, tmp, and 1000000L / tmp)
in fprintf() calls to fix format specifier mismatches reported by cppcheck.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/timers/rtcpie.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/timers/rtcpie.c b/tools/testing/selftests/timers/rtcpie.c
index 4ba42d198..1b144baf9 100644
--- a/tools/testing/selftests/timers/rtcpie.c
+++ b/tools/testing/selftests/timers/rtcpie.c
@@ -69,7 +69,7 @@ int main(int argc, char **argv)
 		perror("RTC_IRQP_READ ioctl");
 		exit(errno);
 	}
-	fprintf(stderr, "\nPeriodic IRQ rate is %ldHz.\n", old_pie_rate);
+	fprintf(stderr, "\nPeriodic IRQ rate is %luHz.\n", old_pie_rate);
 
 	fprintf(stderr, "Counting 20 interrupts at:");
 	fflush(stderr);
@@ -89,7 +89,7 @@ int main(int argc, char **argv)
 			exit(errno);
 		}
 
-		fprintf(stderr, "\n%ldHz:\t", tmp);
+		fprintf(stderr, "\n%luHz:\t", tmp);
 		fflush(stderr);
 
 		/* Enable periodic interrupts */
@@ -111,7 +111,7 @@ int main(int argc, char **argv)
 			timersub(&end, &start, &diff);
 			if (diff.tv_sec > 0 ||
 			    diff.tv_usec > ((1000000L / tmp) * 1.10)) {
-				fprintf(stderr, "\nPIE delta error: %ld.%06ld should be close to 0.%06ld\n",
+				fprintf(stderr, "\nPIE delta error: %ld.%06ld should be close to 0.%06lu\n",
 				       diff.tv_sec, diff.tv_usec,
 				       (1000000L / tmp));
 				fflush(stdout);
-- 
2.53.0

