Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791731;
	b=5mjgXbobnk3MzN4CglACCfbiPAa1rwDlNDM8u3Rz35+F1jmVp06LOJ79X/HOBjfaKy6z
	 lJUY7fRAs/VeU0gNHnencwMmfcSCgvuKWhNbM+nM0GQsBbL4Mp+pPDhqhPOfgdCJYM6Eb
	 1aeuMMMqdGf1GTGf7OPKk2RJWavZI6oXPW/ZJVdRyfXeLH+jj7BHDtS6Jj+z2W6rekJ4M
	 3sDxbML61+rApVAy50eAuyQbWLG6pZsOV89cE+TKpoLPkbualo46HZZdvMwNKdiVpplcV
	 vWG1ij+gaNp4DAFef9S6QzVYJ1ts9GeVCT0Iq2HQLska1JLu3tvNejnKorPt/H4HYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oLWpa/tBOMJv1iRh3bYjfyRyvqgc28kNBHpyCrVw3w4=;
	b=uz2wWFGFG1DqdVSp20R8Ica3FcoiZroasjIdbIr/jD0GusWljVBKSh+2N8/UsPhsLzdR
	 kFh99vCRQtUiXTO/k6D0J6huDP/baXMQbXoyAv4/Zs5owZOdlOXG6e2PQA5bHPjCW3s22
	 MsTnRs+4iAVVj8L3WNe19Vfd6MdP13+zkzwfdi93VWfrSJ5dnH/4oFKJQIY7nhZvCsc0A
	 63RVwiwyGjr1FLlndcX74+uyc0KNr3jqHJ9xXP1wSpe1lhPe6HtPHpocdnTEuyCJbxitd
	 Na9iOZVu6mx8W5X0jzIeIKFWQYH4AGH4qfhnjdsLl9uEpFBfDRtuzix6fUqnzuEmY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBogeyf5;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD1A606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 04:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBogeyf5
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b7b706946so178354eaf.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 20:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791730; x=1797396530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLWpa/tBOMJv1iRh3bYjfyRyvqgc28kNBHpyCrVw3w4=;
        b=oBogeyf5aN3XweiuAsHr7c2PEQPGa26n33BmOXecAyPEcUR249EF5ImsZar7ZmXMR8
         n7fFVctiFfphzgVTMj47O/vc8iKmrvrGTyjx2926m7H5H563nps1+OJl3cp5A1aVpSiZ
         HzuplHMKYirzQDX7Mexo7kdVn8MZROOfqr46+MOTEvq9QA4OgbGA6Gbp8PHcwqAJeI7R
         7pqFmll3ot4Crj9eR8sHEIDnwW0Bth8SucjsiCG+5U7PnnXfRdWFz0xSV+47CVSCOpP/
         zAVjH8YQEv4M6jF+lndFxNCca1LXNOR3Rkf3NmrA3yZA5MW0hhx2EdxaigGxnIMRGXwI
         n0mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791730; x=1797396530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oLWpa/tBOMJv1iRh3bYjfyRyvqgc28kNBHpyCrVw3w4=;
        b=SjI7V5wpwnX1mhnL+lKimGOYsnmhEWYRhwtLTzzyA3WrmRTbfU+TBR/ecXqlEJm+ah
         GuCxUPdHVdDMTnjNzjmTbDcVC3nJnxCnNYjopNjB/L5wDi5EcOyCv9+5PMbVuw3S6BdI
         kfhovGaL8kq7yX9JcdfxPy4CHlP6GZlkmyeB8lwjEz6GvkYLzGF2xUIRGuQL8BFDZbIB
         ctIdY4s9zfmSPAr85Mab3zd04JylYH6AvtFygywhANMQdq/n+ay8PwVpXNvoU8hPuQQP
         g0+H3Zi4DOfYoYl6mZRkq3Ow3pUgLmgdEZvHtnI6/9NoUnFDB2i80w+ipYjsaKPqUPDi
         vNQA==
X-Forwarded-Encrypted: i=1; AL+hErHljrNxZsi2QrMFZhn3UjFDNdQeMRsF28K9VJgY+prvFSM8FUBiDbypCZKkXSGbOwXv/96fWdffcFdnJAIT8Mw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9igTyZWaEtFNIRjFXDr5ge/tjrnLDloasOuk2XVR8T07WWkUHk
	0KAvTRJNEZmcpUIJrdO7XqWS6iD2HHCgTrZ3Joo8d+FmivuAaUyz2kFA
X-Gm-Gg: AZFdTZcd9SvsVV9XRfzAtQ2zL4pORQG+lSY81JqQ+/yWvNwwzqwVeEchdf7D62Qi99l
	3ZiFLm9dwVmrPmvRxjHVsnwdQ5gFwxvsVxGw0act98d2gm0vMt2UGxZyLgGrpX9iI/bVz5wNjnI
	2AEWdwX/YcqxPPoyFHJ8lQ0hiswf/QbHRhrX6MXkLbHLFhjSdjCUCezhEzyXnpmq6A0TnJBeHjU
	fvCPk42dhK2IC00CYnlwoguQ9a2ltaOnkP4xSLNSc/UVDxl7/iv9+e1+h8F+ljrpsnb6RRfK8Ep
	xGmDbg9fsWldn78e/FjRU38Rk4OOOi6Ar/QhbZ6siKHPa35zJ+Mm1xWtsmWUAQEDOV3ni7Jsn2M
	BVjpbjpC2FV4vZ0N1G5/TwZNIL5wnZ96F4LpzpvKJSS3i4oxt9rie2u8hpB2GSBnFoJWcZ3+bqJ
	9YYysKvc3pvnuo4oBTs0HyPLTNv/5ziE4dCGxcim3wtT3yqJ6mJRs/UISQTdZxUQ24FNuO3o3YN
	zCPXjQJpf63Vdjsalj8h7WTkjJG9ha0mdamJt+hKl+lWrtfHiQd03UWzPP2IZ1iD2aKaYGQiRhn
	qMFoP2QRZRWxne2qaTXIXizKK2vkRimCnaMdCmXKrsaS13KrSXVqKEtxOzzHdLRlKzgwEWgNd27
	yFhMFY9KCAj/DMZ3lq/tX2lmeateM6euzm6HPcrkYJXF7FsJiqi6uh/2rHA==
X-Received: by 2002:a05:6820:a705:10b0:71b:7d6f:d400 with SMTP id 006d021491bc7-71c299a2d4emr835333eaf.22.1796791730156;
        Tue, 08 Dec 2026 20:48:50 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm1266725fac.9.2026.12.08.20.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:48:49 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <tom.leiming@gmail.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Yoav Cohen <yoav@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH V2 4/4] selftests: ublk: cover logical block size limits in SET_PARAMS
Date: Wed,  9 Dec 2026 05:48:18 +0100
Message-ID: <20261209044821.1293652-5-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209044821.1293652-1-tom.leiming@gmail.com>
References: <20261209044821.1293652-1-tom.leiming@gmail.com>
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
one page or one logical block, and that a 64K logical block is
accepted when the kernel supports it (THP enabled, or 64K pages).

Also teach 'kublk features' about UBLK_F_LARGE_BLOCK_SIZE.

Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 tools/testing/selftests/ublk/kublk.c          |  1 +
 .../testing/selftests/ublk/test_params_01.sh  | 27 +++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/tools/testing/selftests/ublk/kublk.c b/tools/testing/selftests/ublk/kublk.c
index 77cd56ce015b..e6b0d0dc39a0 100644
--- a/tools/testing/selftests/ublk/kublk.c
+++ b/tools/testing/selftests/ublk/kublk.c
@@ -1813,6 +1813,7 @@ static int cmd_dev_get_features(void)
 		FEAT_NAME(UBLK_F_SHMEM_ZC),
 		FEAT_NAME(UBLK_F_IO_DESC_SIZE),
 		FEAT_NAME(UBLK_F_SUPPORT_RQ_AFFINITY),
+		FEAT_NAME(UBLK_F_LARGE_BLOCK_SIZE),
 	};
 	struct ublk_dev *dev;
 	__u64 features = 0;
diff --git a/tools/testing/selftests/ublk/test_params_01.sh b/tools/testing/selftests/ublk/test_params_01.sh
index 928e72b1035d..20a541c8f05b 100755
--- a/tools/testing/selftests/ublk/test_params_01.sh
+++ b/tools/testing/selftests/ublk/test_params_01.sh
@@ -79,6 +79,33 @@ run_set_params_failure "too large max sectors" \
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
+run_set_params_failure "max sectors smaller than one page" \
+	--max_sectors 1 ||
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

