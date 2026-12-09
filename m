Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791723;
	b=rh0YzK9YOlrUOqPhF4LuEEPVLZGlcxa8d0Vx6y151czNpMDw55HLwHVmkd3HWl70IrU9
	 6lUdfZqc2peWlUOfHoM8Fpm/damSfyDoLFNPps54NxvOwlhloF1fAuC7FRsvcjD4jtBtp
	 JSO+DkZFCWFQdLMMqtXXJaLv1LK1+hm6ov0Z8giCY51kyXCvFecEsPdXyhDBLBq6KxOOL
	 Bvt/LFF6yaaXdxpwuqQKIlv+g/8i+vrE/U/O1VGBTMa7pkrbABZY6Bl6L5Wu2Jk1Z3jED
	 VD1ANkodj/vuyie4YU+3h5HthjbIrwk4R9GVm5tYpoNilKbT7ovSG2gEHbfcYpwLQ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJ6Lzyu5QiYCtieXLXqFvC8ZawpPLp0lu8ung+n1u94=;
	b=D3Mjt68m7P/oM3whhVFfnd1WlW03NF5BHopt8xbx95UTFR8ho22MC9gTBCF2S9Xun7bd
	 ULzzYzyDr9CWeWKk1BddhCHQFmtZfCMetTC5Cgtk2W+nBbfTa9eANaKq818qIVFcYozno
	 rIPSLH72mPiLnKX6iY6kMV5WGXmCHulttY2EsrjZ1pPEDpSWpcjahTH9HcbBzyF2eh11Y
	 9iXT0QUdRvKJX6mDEyjojmzooCXd9BuRKSn5FcJvWjdy3FPilC0T5bJEHcQ/UB87V+DaD
	 CljmSWVj1ggpURwgYalR2QhgDecY7GycrGdLtYEBx1u2CdPtzjwnimAh28bYEbKihEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXa5+zLl;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64850606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 04:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64850606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXa5+zLl
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4d113bb814eso508530fac.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 20:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791722; x=1797396522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJ6Lzyu5QiYCtieXLXqFvC8ZawpPLp0lu8ung+n1u94=;
        b=TXa5+zLlZSkV6RyQcgxX7TCzorfKhdlWs8OjN0x3F2qvY0KpuaazgrOs6WgQ5WVMkm
         Ys8ICRZCc5teR8Blp+fJZJBmAmNIVanLXhxpgAW0K4VyhE1T0B309VHIjC3+73xJgGse
         Zw/D09OcOUC2uUrw8YKEbtgvLzbc6oLuA7eu6NzbZY+PjScDFXXjxXhqK4+l1QBUkJ5O
         ohd583RIKS6YLoS/kH81vejVTJOImndh91bCZey2cdZ3AW0yyhrDs2Qm/7VfYognsbUv
         0R5DRbtVOX+alhQ7LUm1IHvgCCP2DvqrEN+qTU+IoPAdKeZsEJP2mvrLjtsBcOgtbb0N
         UrKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791722; x=1797396522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJ6Lzyu5QiYCtieXLXqFvC8ZawpPLp0lu8ung+n1u94=;
        b=MP6ZeGLxq99UZPqqhXE2LJU7jWjknKJCfJzEPQryBFK8fKHsRGo72fDzELgdBHipir
         zX/deH9+DMCxENsu22sb5fmm2lPGUA/mIfGoz4OgwWPw48T8Ifa4jVgqsOf2MKZT5v9H
         wrslamh+EsqWzI9HHWgkLOVhK6YxmQZJHgtUU3xGeb08+SVUOMe4+TUYS6OCghoQj2go
         kHwnqGBUBSq/xA+WRcVJX779PKZAZqs9Yq7vVjYQy0W7Jf6I6pNvwKI56862k7jUnJNo
         P/IY5p2DKzpcADc6pFzonqklTMGRv/MoyQvbyEAlFshqvW3ruFNDEDSqU3RhAXRvSAp/
         0ngg==
X-Forwarded-Encrypted: i=1; AL+hErGvxWOVM/DmCCRP57ieHU+tO0P27YgTv3+hNNhAYAClI0G5vRKCzjl2JzpwBjiABQp7BeomW5qhFEsA6v1eU34=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt0ybiUuGA6VuMKRmk0mrf2/WI1Ri2gi2AQaL1wuZn/6nOjkAV
	d+4Zot/cpl8ZmzpeEMuOpad0h9DcV2q1gkO0ICsVVE3/KLDf/w999czfu9MxHIJheYg=
X-Gm-Gg: AZFdTZckSIYBs+ziXqwdeLSU2HlpuexVchUFezu9RUYcuE+E5Qyv2cahjNNZvdvj8t0
	EIqNeo6nZaDL63GzrKK+O9KeOFntp/6IiUTvW1YRETisBWbfS37qMaYH+HaB6ffyopkhKUNhAvK
	Bgm40nzgl8ZDWyD5ROHsIiNx0nT6Rs//ff63L1DmQfj5nTJnQAEjRProTXfhQ5Nx7QdvXhyId+I
	+C3JxwH5i+EoMcZVTb29MDEjomkg9svBwETPlf4J4Chbvn91bckdmGYWyzIGFPepYyQaJiRqTOF
	TEZrume6Jksu6x7ervIPfP0qWuZpkx+K26/ksX1bRWiRZK70xFeK41vq1I++FMhZBbH0Zyctc9h
	EBDqxgVEtMfytb7L6bkcbWxsjoxdtCRmA674uyMbQbnlTMpTHy4V1cCO8U9+uE5E50w5490mPN8
	SKqWJB72VLsJk1xNZt0bKy/FGH3ndaocj/rwhlYBgfMmMyG6ztQFVKkpWyht+oDvXu4Ofo08isk
	/fT04LI4o0ikaxA+IPzeYA3b2U2mG9y3GiioHnk26S/f8ECn+u5NmuGINGL/xkrq93hBNk1hpHl
	0AAJ+FlMc7XW3fVtoX4kHV60BbnEaBrqJY8DJbyI9vjbrLBX0iNRZ1C7T8PAzls2tcNmWJtggO5
	ts9Zb5vL9bRVhJwCiUHkLuCrTDBUbo4yV2o0ltVS7C9GjlbnoGUDtsAobhpE=
X-Received: by 2002:a05:6871:5213:b0:4e1:7937:dc6e with SMTP id 586e51a60fabf-4f1ea029e97mr3183256fac.11.1796791722393;
        Tue, 08 Dec 2026 20:48:42 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm1266725fac.9.2026.12.08.20.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:48:42 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yoav Cohen <yoav@nvidia.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH V2 2/4] selftests: ublk: add rq_affinity test
Date: Wed,  9 Dec 2026 05:48:16 +0100
Message-ID: <20261209044821.1293652-3-tom.leiming@gmail.com>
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

From: Yoav Cohen <yoav@nvidia.com>

Add UBLK_F_SUPPORT_RQ_AFFINITY to kublk's feature table, a
--rq_affinity option, and a test that writes and verifies data on a
single-queue loop device with rq_affinity set to 0, 1 and 2.

kublk pins the queue thread to the first CPU of the hctx, so submit
from the last CPU in cpu_list. That way rq_affinity=2 always takes the
remote completion path.

Signed-off-by: Yoav Cohen <yoav@nvidia.com>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Link: https://lore.kernel.org/r/20261028131829.45803-3-yoav@nvidia.com
---
 tools/testing/selftests/ublk/Makefile         |  1 +
 tools/testing/selftests/ublk/kublk.c          |  6 ++-
 .../testing/selftests/ublk/test_generic_19.sh | 49 +++++++++++++++++++
 3 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_generic_19.sh

diff --git a/tools/testing/selftests/ublk/Makefile b/tools/testing/selftests/ublk/Makefile
index e3a7712b4d83..db73f3bea2a6 100644
--- a/tools/testing/selftests/ublk/Makefile
+++ b/tools/testing/selftests/ublk/Makefile
@@ -21,6 +21,7 @@ TEST_PROGS += test_generic_13.sh
 TEST_PROGS += test_generic_16.sh
 TEST_PROGS += test_generic_17.sh
 TEST_PROGS += test_generic_18.sh
+TEST_PROGS += test_generic_19.sh
 
 TEST_PROGS += test_batch_01.sh
 TEST_PROGS += test_batch_02.sh
diff --git a/tools/testing/selftests/ublk/kublk.c b/tools/testing/selftests/ublk/kublk.c
index 115f25351d30..77cd56ce015b 100644
--- a/tools/testing/selftests/ublk/kublk.c
+++ b/tools/testing/selftests/ublk/kublk.c
@@ -1812,6 +1812,7 @@ static int cmd_dev_get_features(void)
 		FEAT_NAME(UBLK_F_NO_AUTO_PART_SCAN),
 		FEAT_NAME(UBLK_F_SHMEM_ZC),
 		FEAT_NAME(UBLK_F_IO_DESC_SIZE),
+		FEAT_NAME(UBLK_F_SUPPORT_RQ_AFFINITY),
 	};
 	struct ublk_dev *dev;
 	__u64 features = 0;
@@ -1909,7 +1910,7 @@ static void __cmd_create_help(char *exe, bool recovery)
 	printf("\t[--nthreads threads] [--per_io_tasks]\n");
 	printf("\t[--integrity_capable] [--integrity_reftag] [--metadata_size SIZE] "
 		 "[--pi_offset OFFSET] [--csum_type ip|t10dif|nvme] [--tag_size SIZE]\n");
-	printf("\t[--batch|-b] [--rotate_auto_buf] [--no_auto_part_scan]\n");
+	printf("\t[--batch|-b] [--rotate_auto_buf] [--no_auto_part_scan] [--rq_affinity]\n");
 	printf("\t[--io_desc_size SIZE]\n");
 	printf("\t[target options] [backfile1] [backfile2] ...\n");
 	printf("\tdefault: nr_queues=2(max 32), depth=128(max 1024), dev_id=-1(auto allocation)\n");
@@ -1989,6 +1990,7 @@ int main(int argc, char *argv[])
 		{ "batch",              0,      NULL, 'b'},
 		{ "rotate_auto_buf",	0,	NULL,  0 },
 		{ "no_auto_part_scan",	0,	NULL,  0 },
+		{ "rq_affinity",	0,	NULL,  0 },
 		{ "shmem_zc",		0,	NULL,  0  },
 		{ "htlb",		1,	NULL,  0  },
 		{ "rdonly_shmem_buf",	0,	NULL,  0  },
@@ -2136,6 +2138,8 @@ int main(int argc, char *argv[])
 				ctx.safe_stop = 1;
 			if (!strcmp(longopts[option_idx].name, "no_auto_part_scan"))
 				ctx.flags |= UBLK_F_NO_AUTO_PART_SCAN;
+			if (!strcmp(longopts[option_idx].name, "rq_affinity"))
+				ctx.flags |= UBLK_F_SUPPORT_RQ_AFFINITY;
 			if (!strcmp(longopts[option_idx].name, "shmem_zc"))
 				ctx.flags |= UBLK_F_SHMEM_ZC;
 			if (!strcmp(longopts[option_idx].name, "htlb"))
diff --git a/tools/testing/selftests/ublk/test_generic_19.sh b/tools/testing/selftests/ublk/test_generic_19.sh
new file mode 100755
index 000000000000..1d412b4b3318
--- /dev/null
+++ b/tools/testing/selftests/ublk/test_generic_19.sh
@@ -0,0 +1,49 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+. "$(cd "$(dirname "$0")" && pwd)"/test_common.sh
+
+ERR_CODE=0
+
+if ! _have_program fio; then
+	exit "$UBLK_SKIP_CODE"
+fi
+
+if ! _have_feature "SUPPORT_RQ_AFFINITY"; then
+	exit "$UBLK_SKIP_CODE"
+fi
+
+_prep_test "loop" "write and verify I/O across rq_affinity settings"
+
+_create_backfile 0 256M
+
+dev_id=$(_add_ublk_dev -q 1 -t loop --rq_affinity "${UBLK_BACKFILES[0]}")
+_check_add_dev $TID $?
+
+rq_affinity_path=/sys/block/ublkb"${dev_id}"/queue/rq_affinity
+cpu_list=$(tr -d ' ' < /sys/block/ublkb"${dev_id}"/mq/0/cpu_list)
+first_cpu=${cpu_list%%,*}
+last_cpu=${cpu_list##*,}
+
+if [ "${first_cpu}" = "${last_cpu}" ]; then
+	_cleanup_test
+	exit "$UBLK_SKIP_CODE"
+fi
+
+for affinity in 0 1 2; do
+	echo "${affinity}" > "${rq_affinity_path}"
+
+	# The queue thread runs on the first CPU, so submit from the last.
+	taskset -c "${last_cpu}" fio --name=verify --rw=randwrite --direct=1 \
+		--ioengine=libaio --bs=8k --iodepth=32 --verify=crc32c \
+		--do_verify=1 --verify_state_save=0 \
+		--filename=/dev/ublkb"${dev_id}" --size=256M > /dev/null
+	if [ $? -ne 0 ]; then
+		echo "fio verify failed with rq_affinity=${affinity}"
+		ERR_CODE=255
+		break
+	fi
+done
+
+_cleanup_test
+_show_result $TID $ERR_CODE
-- 
2.56.1

