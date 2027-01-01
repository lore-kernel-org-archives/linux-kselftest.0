Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827253;
	b=jJ4SPhl/KArefUrz1OuHFuyMGRdrnKOTuCQvBTIlBqnbru3m6VTmEaZqcid42kNPZXRr
	 vAh6Qe0A1RE7ihHYFdsghGKr+7mfHx/ycBtKFJ3cdsB98DcZQLPeEfIAN+LvvJbdHZNgm
	 Q6RHCoqQWf96YWn0GA6zFL3nzuRKRmNRVyGBunOkSTF9ehgnz4oDccZWnInNJJi6xCjAo
	 vQi1WzHrqVeeEu4HZFEOk9/eDA3DFwuwPHcuNecSV5wiQdoU4d0VPKcQT1r+Ge2PGjYiV
	 2f+2X6ZkgsBgtoUqQvM2FcHV5aWySVulTHhnhTod6ZP4Q4ACcV8wmfllrxviCUwo4Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xtNB7kppltcHtJfV8uebRF28ceBeQL5dy6wAHepf5bg=;
	b=EQlsO9FLCVoStiM9nu01toeKqRRjK3yEvSr/KIQr5JWeGf+r02LrVxHes3y2uf1cF2LR
	 vd4b2Z9sV3KPYhLUl9Lrk2aRj92b9ApmOK32BeHlxDAJb/CK+3mig9XGU6ZgBqJhPf8/G
	 CZIBMqB2f/NELURmsCltcwky2x1o5tIRM43YK/EkMlNf1qPNy4am5bKMjQv6oQ3nTWJF9
	 9UwESoq2bCrA3gMCxUZ3+cgPMJhN9A4k0b+xE0If2lVjh0epj8wOCfsjigLqhCbquXI12
	 oGIfxp2OWEn99yuludtl1yjnUGBJ1cgNMgC0fXWHZ6KyXWabnIzM+mLsHvfnZ5pAleA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=evalinux.com;
	spf=pass smtp.mailfrom=evalinux.com;
	dkim=pass header.d=evalinux.com header.i=@evalinux.com header.a=rsa-sha256 header.s=google header.b=Eb3mDy+9;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF34606A698
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 18:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF34606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=evalinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=evalinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=evalinux.com header.i=@evalinux.com header.a=rsa-sha256 header.s=google header.b=Eb3mDy+9
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71dfc4d5104so4998227eaf.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 10:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=evalinux.com; s=google; t=1798827239; x=1799432039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtNB7kppltcHtJfV8uebRF28ceBeQL5dy6wAHepf5bg=;
        b=Eb3mDy+9n7ZyJ2t+zIFcldS19aNOpV1ei5Tb3fGEEf3MxU/OKU93HFRl1kvCBwzmdW
         ESe0vMm6ngN+MJADXrmeBbuNBQeO1pbAnHpOFbrHiMKiW3/imWB3VXRP2qk+kP4+IklB
         C8HZ3xtTT8E2FDdyZzgNejjqQlIv/T6Zmw4uj4RJBcjJuaka4psU6XESOVq1/9Xzc/BA
         MR5X3cfVKHwzCMkVnXzsCMTF7mge9kddv9mU72ZPkGgcS3ETXuO6z9+j7fnSriY1KRFL
         oIpJ7VHOrxGQctYQvlGd8dDvpRP8uhG2hvUaZt7Op2fC46/TziKzQKj5JCa7/kdYED9O
         bRpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827239; x=1799432039;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xtNB7kppltcHtJfV8uebRF28ceBeQL5dy6wAHepf5bg=;
        b=qD9KVap+hP7EHTleWHnEgkR9p0aihaarg94gokZ0mm4FoRaQuDOG7bGpIL0yB9tkmq
         ibJUcQ3B6NF6kl/OAhHdBBslFDXh7t/DEBFaUjWW/RVAmaF5VS01hqQ3OtROuoU62XJQ
         eWjHcd3udDvnjTVINDk6tKIdiqTrwzMKeNDv8yFk+m5aBOop0z0lQWTrvWT3sWBf7nm/
         0R8Agx7tUeV4JbrVBXrw5ohcMEDQQOtxyqDtFKY8DcyDaFxSCIyIB3DwsQWkc41WSy1q
         stZ+cecDNTqLHPRKkSHHN2tZYrC7Ug0e2dNAAQgG2ztsLNfzD3Cr73BBngEWFBICR1BS
         BsPw==
X-Forwarded-Encrypted: i=1; AL+hErEW7TJ8kU/+PqPQcWcSG7cawHLMq7QdZjdVx4l8vU83X5gIBqCIEmhkiF+qVVI2tNC9sVGbv3/pJgjNSe0TmNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB4o+hVGQqpBlQbWMUGKAzy/C43pCS6ukjcEzEIIaIRg+4r5jU
	uKC0MLeQ/KgO8DXrkLuHcMEZOZjY8nujtOl5askPTi4/DR1/1Nzg1ho+teBL139qUXI=
X-Gm-Gg: AZFdTZdm8PaDeJCO6FVUr11t4Dpk0Jae1tt+ma3mloQv4LgsotVwzZL76776rNirh4V
	uhSWVf7CvtoGJ9C/uwXLd+yoK9q3tqCG2A8VzTDRNDUSlAfJbnTKKh3gyZUwFqhz0CRxPiPUOaD
	7WOGTbpinLvh5Kb8oJSet7FUrm1Ow2hP18j1kN3SDAXnU4an7G4qDQmyFoNI6zv5hFSCNnUCR9/
	iCFAHbpR6wxrr82i/w7l2EMn36HON2dFVlNLdg0hbYEqnarOzHMORPXMj81Ka8PWLDjevctwt5K
	UGsbhgwPj8eHcwESK9mNwMgjW93FKTnERq+rIlR+5X5xpcF2xzWgfCpvaSZMtjEf5S/a2vYrWDa
	csyxUz1gMDzBiw0b8g2WQRXPlu0P4F89E/T/etP5fp7kl9EcspbzJExKFGBGs2trou4FZZqnrJp
	J+kjtz7CHswrXHL95bY4XdydiBKCZ70iv2qK5qKXhTsCPOghL65rJNOvltsOEXTwYHAaeGyT2J8
	10HmPNhyg65rbuYoAbgb+YtPPa55OWN8r4fNrj1iGQ9HuLkRBDvbasFa0EOsI+gpI7VJLc8dC1q
	qIgB1pGUQu6l0PndpbAMdlYSoXWJ6dulOsCBvRSXvbS+qzh34XwjPMqgHO8RL8/nvcuQRPMxr+f
	gDpkPZvoMIDyM8wLpqb9QmS8/q/c8ZlCXYBUYJw==
X-Received: by 2002:a05:6820:55da:10b0:721:6505:26dd with SMTP id 006d021491bc7-73ac8a16567mr19035900eaf.75.1798827238864;
        Fri, 01 Jan 2027 10:13:58 -0800 (PST)
Received: from desktop.casa.g02.org ([187.247.185.7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5290ea024a9sm16875637fac.13.2027.01.01.10.13.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:13:57 -0800 (PST)
From: =?UTF-8?q?R=C3=A9nich=20Bon=20=C4=86iri=C4=87?= <renich@evalinux.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Ibrahim Elshahed <lshahed@amazon.de>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?R=C3=A9nich=20Bon=20=C4=86iri=C4=87?= <renich@evalinux.com>
Subject: [PATCH] selftests/sched: Set cs_forceidle_test plan after setup checks
Date: Fri,  1 Jan 2027 12:13:40 -0600
Message-ID: <20270101181340.570582-1-renich@evalinux.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cs_forceidle_test calls ksft_set_plan(2) before verifying that it runs
as root, has an SMT core with two additional online CPUs, and has core
scheduling enabled. When any of those setup preconditions fail and the
test calls ksft_exit_skip(), kselftest.h falls back to emitting a single
skipped result against a two-test plan:

	TAP version 13
	1..2
	ok 1 # SKIP must be run as root
	# Planned tests != run tests (2 != 1)
	# Totals: pass:0 fail:0 xfail:0 xpass:0 skip:1 error:0

ksft_exit_skip() can only emit a valid "1..0 # SKIP" plan while no plan
has been printed, as noted in tools/testing/selftests/kselftest.h.

Move ksft_set_plan(2) below the three setup checks that call
ksft_exit_skip() so a skipped run reports:

	TAP version 13
	1..0 # SKIP must be run as root

Built with GCC and Clang with LLVM=1 on x86_64 with zero warnings, and
verified the unprivileged skip path locally. The privileged root
execution path was not run.

Fixes: a3130bcaad88 ("selftests/sched: Add a test for stuck forced idle under core scheduling")
Signed-off-by: Rénich Bon Ćirić <renich@evalinux.com>
---
 tools/testing/selftests/sched/cs_forceidle_test.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/sched/cs_forceidle_test.c b/tools/testing/selftests/sched/cs_forceidle_test.c
index ca89a4633a13..196f9df5c61f 100644
--- a/tools/testing/selftests/sched/cs_forceidle_test.c
+++ b/tools/testing/selftests/sched/cs_forceidle_test.c
@@ -407,7 +407,6 @@ int main(int argc, char **argv)
 	}
 
 	ksft_print_header();
-	ksft_set_plan(2);
 
 	if (geteuid())
 		ksft_exit_skip("must be run as root\n");
@@ -416,6 +415,8 @@ int main(int argc, char **argv)
 	if (!core_sched_available())
 		ksft_exit_skip("core scheduling unavailable\n");
 
+	ksft_set_plan(2);
+
 	progress = mmap(NULL, sizeof(*progress), PROT_READ | PROT_WRITE,
 			MAP_SHARED | MAP_ANONYMOUS, -1, 0);
 	if (progress == MAP_FAILED)
-- 
2.98.0

