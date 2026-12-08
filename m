Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725445;
	b=cg8beh599I8/+9hxLTRSm3W4Qdkchg2sBt1uSQtXQ75KTi/0gK6F4SKyTL0ejVv2dk0t
	 ydHsIpQY0cMLsq11+d3TvmZFFtd+o8nfEr5/0gcQuoDdB4w/NEz8LKp4iDt+OaWu1nZMF
	 ufqy42ZtV9EY50dVqjNlKmpFRnwhDzOzsOtceuB+l3G5dms8//xdg+pr/1FqN2h3yVYbD
	 obj/WaQ5hj2nu11+3YiJzYm2xzyNbrs7OxAXorf5mNrQiRAz9zQ7kOorWJD4fBOtKMn4h
	 j0lWL3777yzwclnbQ/SFB+/3/DlGfxtQFKZFe+9zWLuKyh2bSnlFE1csZQslG2O8fQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=joouGSakZzTO+fjjs/9KfLkKWAIhLxLYaV5AIzz7wGU=;
	b=VVZ3YDRFJsXFdSXWQhVOYbtDegX5H1mozQ+rSJspA0bQgU1pueUoP2oXlMl+kJc+KR+Y
	 WeYhg8CLbbYUupXwfYXy4wSEFi8RKZgSCIzXkUa8+29EhZhtlRx6979O9taarjRHBxmUP
	 XvlS8xLAEfq7iRUfppi6atQY8qsNuQOeNWHRR1BuHeIb02Oftot7aUq6bM/7ikVD6NLZH
	 lUUvSTtf61np7w3Jv369mb/JlGmaSpDdKxH/1yzRLFamc+XiMgybPhfL0qL0fqCCKR7Mz
	 +Oq+41J3iy6BC6zbzf/MInlYPSSu4Z6n+SWM1CWK9J6wpl7AlcfxhYN9CmTWcwN7owg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/kHQVZT";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F47606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 10:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/kHQVZT
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-716d052dc23so266485eaf.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 02:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725444; x=1797330244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=joouGSakZzTO+fjjs/9KfLkKWAIhLxLYaV5AIzz7wGU=;
        b=f/kHQVZTQsrzu7nZq6XXl1rPlKr+mWtKrDweTKA8K3I729FnI8yvclcC+TwhyLAc8C
         kLRoujqhgraQe8iPBMf5SaxYq9ENfxBGI81b3Inm5xgWXmhCM6LY88NAv3M/JyrU8YRP
         lLcw8VPoN3tv+sNjuRoDnPfCf9RhrUoc+b9+OmONJpNm7xvSqYNLPB/x8Sbw4frX7Bm6
         KcM79vf8zE7C/s9NX+lr4AeGuGhTxl76tmy/mihBgxlYpvFTP1W87coa5yDHQTeF26AK
         DpEzign9UdFMfs//xOrH2WWp59VvFDGSpQedGEHddEJfWBFP09dcA1CM+Ie+wCy66nKh
         D5EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725444; x=1797330244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=joouGSakZzTO+fjjs/9KfLkKWAIhLxLYaV5AIzz7wGU=;
        b=zTfRFzA8KwRqa3Ecdd0GMWYm8LxCLjSqPGw0RvbZTkGv2TL5brgiQT70KrWhlXZ6Hi
         aztU38LGFjBIVsQlDP7FtH8VAwmz8Qm6M+InK4tw/5bEtS+TioutC416VQg+Zzz93Zgv
         QJ4ydu7HxF5x3mrTA0l//cX57M7VTlL10fCH/iepbbJS2G1R+R8rveDuaB+FmvYJYMUT
         JD+tiWHIh0r4Ry+4S8kswZqObLk+FM+KLCgQbyEvK/2ALP5IpazWhxQzfZodD0G1swYL
         pHKHzGpSzvAQIq8dCJPdJUox4SfZH/JoBkRtIm0QC/dxIGm9tU/3OR5oEvGLZfw3dvpA
         k7Bg==
X-Forwarded-Encrypted: i=1; AL+hErFnFdj+ujoqEAyaBVbJaA6LLhqKWZGx+gGeHAnuH1tRnON/jACYKu9ei9AY0wu5dXMj/U6p7nJevhBVOcc+MJk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lZPzQfQl4uVt+UisJmhxjTZws2cUnXaD1guzqgEFhQGy2rsXW
	YRXe5tRskKzk64Lm9Btbuxxy5H74seqshBtYjrSSOuM7i+kaDIW847ML
X-Gm-Gg: AZFdTZfs9GslckyZT2y+lmF6zbCXBxmzKJ13QVt97myHelJN/lU/7VFF1TMQxcGJLS/
	ug71Lg/Nnn6/8LGAUxpNgnW9lfNqw9Q1VBlgSYFOJwCZFU+p1YmYkgISx8dF1NfH4fWrLHv1fZR
	pcCGSFjXaobp4q/YZ7Jia7rWgKZqotILXZJGtgT1kJVZtr5thUw/1e8URz+1LkSv2Cu3RilLq2i
	H90HIolLhH4tTEc18LC25nQPBZrfc5oPK7nOwO+H88vPTaiXgKlQX/KR/wPKj9vUCW1UwBkHqQI
	qvKwBpJtfHee0J/dg0l4uwrWOJTFIDxhs2iRNfzhH2SGpiN20dxUdt7XVZ77oJ1BZVkZROhNUes
	/QhgCaEJ75Lma4DvyzEN6YvQMXXp805CXuWy10nArCLPbZDugAs98Oh1grBQOoybkWc9D3qyeuO
	MP9T0WNKWJLwDPe1Asv0S1nWalMdgNM/jZvt6hCwgQyI+lI9/EHECnsTbXk8E8hzGmVBblvIFEt
	1ONlvVOPFtMTGlCXVNS/a4DjuEjLlOofPNyjX9BixOaL9MzQDgF9vvFlUyPCHJCH8pbCRPg5oyD
	mgRBMNJ9dur3A2ndiYOc1ouLKcz4tAbKghaiyMHsosnb3MyEKqX1gWD1YqICnXIEvRmdTlZa0Eq
	mLYjtJO4rCjNBYB5sZAhmREXLcmiZfQlSmAYcXE3SEZjg07Kk/cEsf8sUnw==
X-Received: by 2002:a05:6820:81e:b0:71b:7e60:c346 with SMTP id 006d021491bc7-71bf22c8332mr11308170eaf.70.1796725443693;
        Tue, 08 Dec 2026 02:24:03 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm9221935fac.12.2026.12.08.02.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:03 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 2/2] selftests: ublk: cover logical block size limits in SET_PARAMS
Date: Tue,  8 Dec 2026 11:23:48 +0100
Message-ID: <20261208102350.744321-3-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208102350.744321-1-tom.leiming@gmail.com>
References: <20261208102350.744321-1-tom.leiming@gmail.com>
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

Check that SET_PARAMS rejects a logical block smaller than 512 bytes,
one bigger than the block layer limit, and max_sectors smaller than
one logical block, and that a 64K logical block is accepted when the
kernel supports it (THP enabled, or 64K pages).

Also teach 'kublk features' about UBLK_F_LARGE_BLOCK_SIZE.

Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 tools/testing/selftests/ublk/kublk.c          |  1 +
 .../testing/selftests/ublk/test_params_01.sh  | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/tools/testing/selftests/ublk/kublk.c b/tools/testing/selftests/ublk/kublk.c
index 115f25351d30..b366b7092e8e 100644
--- a/tools/testing/selftests/ublk/kublk.c
+++ b/tools/testing/selftests/ublk/kublk.c
@@ -1812,6 +1812,7 @@ static int cmd_dev_get_features(void)
 		FEAT_NAME(UBLK_F_NO_AUTO_PART_SCAN),
 		FEAT_NAME(UBLK_F_SHMEM_ZC),
 		FEAT_NAME(UBLK_F_IO_DESC_SIZE),
+		FEAT_NAME(UBLK_F_LARGE_BLOCK_SIZE),
 	};
 	struct ublk_dev *dev;
 	__u64 features = 0;
diff --git a/tools/testing/selftests/ublk/test_params_01.sh b/tools/testing/selftests/ublk/test_params_01.sh
index 928e72b1035d..aa7da271d6f2 100755
--- a/tools/testing/selftests/ublk/test_params_01.sh
+++ b/tools/testing/selftests/ublk/test_params_01.sh
@@ -79,6 +79,29 @@ run_set_params_failure "too large max sectors" \
 	--max_sectors 2049 ||
 	ERR_CODE=1
 
+run_set_params_failure "logical block smaller than 512 bytes" \
+	--logical_bs_shift 8 ||
+	ERR_CODE=1
+
+run_set_params_failure "logical block larger than max block size" \
+	--logical_bs_shift 20 --physical_bs_shift 20 ||
+	ERR_CODE=1
+
+run_set_params_failure "max sectors smaller than logical block" \
+	--logical_bs_shift 16 --physical_bs_shift 16 --max_sectors 64 ||
+	ERR_CODE=1
+
+# the limit is 64K with THP, otherwise PAGE_SIZE
+if _have_feature "LARGE_BLOCK_SIZE" &&
+		{ [ -d /sys/kernel/mm/transparent_hugepage ] ||
+		  [ "$(getconf PAGESIZE)" -ge 65536 ]; }; then
+	run_set_params_success "64K logical block size" \
+		--logical_bs_shift 16 --physical_bs_shift 16 ||
+		ERR_CODE=1
+else
+	echo "large block size unsupported, skip 64K logical block size case"
+fi
+
 if _have_feature "ZONED" && _have_feature "USER_COPY"; then
 	run_zoned_set_params_success "valid zoned params" \
 		--param_types basic,zoned ||
-- 
2.56.1

