Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791727;
	b=CqqdJxh+sPEggj/CWyDCUhCnDljIrtH1CYjuwfPj5OrkDgkN+6/g7NoluilKn5PHO2cl
	 waHhhs4kX16QaQalmXBVNh/41OYJ9oNEnLGf4jXopXxrvY425wu6q1NAyTKp0oWxMbmdo
	 dtte1amJy7ZhJ/SqsILz7xBehErk3FM6ujmMTkD+N8gPJC6QXBN8y5e65YeM6QuetpuB/
	 SKqR9ZbUMfn6pTcuRzC3E9jtJwA8YBmWWJwtzUH2UZY+kM07T1VDn4xhl2HTDb33iTs5Z
	 8pgEWzYWmNxir3p9q5mmzOuWEXS0KEopiwxpSJyIggRLAG1EhdiegEJfSCYO9hP0gNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wE5LMLfA+zeCVkS2n+hSNxROIpGRc+y2gzvxLI6SvNs=;
	b=PKCShEm9KQKMguoAppoWLKuiIdPH7lo6TX9ZfVFYcgme9NVaqLBQFFgZcrqUtk4DuiP6
	 yKlfA5s83VnW5v8Tl7ASpC5YwQlClSvkUJ1jlH2D1RNq2B5KCwWIeLrQElD1zds9uGHdb
	 BkOJnnlssuutWViiyCiJfBg078I2BTi0pGoQ4RqI4bZgiZDhT/WRH/MuQ6GeaycgcQwcG
	 X6CgWGQqwZ78MiQy1bJN76A7hqqdppY6YWoLTXRzdqatgqGbHegr5ynlnKql3MfTg26iC
	 9tu14WapP8GjKj4NIWs9FuAqX8F0deXB20e3Ycr4R9f4aqeid694MP03zR63G7tElxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOwsoMts;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC54606A330
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 04:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC54606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOwsoMts
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso227481fac.2
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 20:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791726; x=1797396526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wE5LMLfA+zeCVkS2n+hSNxROIpGRc+y2gzvxLI6SvNs=;
        b=xOwsoMtszjkt3aIsGEN/TOajc8qCdkw8xR2QDGZxUy0MVk4XMTBjtL5GxaPQhMMEdY
         7c3Z4REyizJqSy2k9n8Kn7iwAb730aMyHa8NjcNjP/FjGKKP5S1/zNLyhP93iVtiN5Za
         Q7XEdF+wukEX5S60yHoF0OQsMzp35Wun+087+y0bxPPK9py71KebDCIG4kgRXPxkBW5O
         dXjMZj0h+8t8WFj8yEC2DTQii6aONXfIH8/skduk2NgKhtmmsn1+JsOaunnLEaVO4pbI
         Y64xSuVlPCs+Kvqj1k6W/UhhxV1igeDahfISFBqKcRQlde1JQBPgtff90JyHdn+chzlF
         J1xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791726; x=1797396526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wE5LMLfA+zeCVkS2n+hSNxROIpGRc+y2gzvxLI6SvNs=;
        b=nRLLNWFX87vbkr0bUyd2dN+LBTrDxqLGeLoPkaa7cjT5I1VArpyPI2Fb9enf9jfiPk
         IBmPb/m6P7Muz7YOsdD6WVnOCilkgUGGe0lgHfiRKrZW/1B4HbEMIoRlIZmXj8fqRaiT
         JWfiMNb4XWQs804InUEfc6So9ugMhgW3S/wnzyuGNQYnPANd8H193oQcpywnW5Cc4VOd
         WQIj5dTA6+yOZ55ewbJE5YPzkZwXF76wQ+aBXLJY9aA1O3JGsz2aWZYu695E0zO/TKix
         of36Wx54drUR9cNuMXfTGYsWZpIYl2rV2afb2+kogZtU6obZjIDl64zJiBu+LuNWn4UN
         MV4w==
X-Forwarded-Encrypted: i=1; AL+hErFZIYERStx4QOHynIinmpoaUrLjVkfUtjYAIr56pGW+s2zKRPV79KAEpw7qrU1dfMm/t/2qk9xRkfep6a1JfKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgswMPX7b40LtBs0uHfXS3TjEF173Q8JVuAwN8VG09/Y1Qc5Mr
	OY+EN2uhtaOXXv5eiJ4xSs7WxqJvFAaDvXoQHvTCoysZC/kTLc7fmRKLL+8uPrRq7gU=
X-Gm-Gg: AZFdTZfpP4SbPzvRfaTIkc+4N6lroyFgJ8n9nE3N0nds9L1fbIkQplRAx020zjRDPzg
	TqAtGurbSO8D/Hh3LyaHG+cUFHBmiCqHhv+4+95S+YRAr6qwGzmxVQb024H09Ps3Y6JEz1nWYpy
	uRfLDQ1Ix5zQZ2vaXUwO+WeOv2oZ9305WZI/3Z2k3RQheBE55fMuw+efcR0mMJewWTXPzIWf6tP
	R98XAkFAqClmwGtaCF8x29kEY2I5scUD4692bExiOx4h12itjOL6wdBlBx+DzLl6jjEfceCDrUp
	N3CnjpNIKmqNkONWGxctYVrOI6w0iMeooVzpz/iRbVjiNyJzfunYfIqA7OvXYI1D5DAD69OVLWP
	sYgNpfLA0RBdCOfqfxzsgMWIpBe9nn3BktXepT7zPYjrZ3K+7zK2/LOAZMVfCvxYm0yLLGDGq8v
	uPXBg7AUy6HgnAnl21gb27kFKcRwHoL071jjGrFoyLQYuZWPh/xj9VClJu7cJm4ANH+Gcr2+R2I
	i6H0uDJU/+1ngWq2oQwWNJ3u7mOegIhvwJwix068wKvu3jlPnsJN11i0DBvB7YyIVor6LzomBUe
	Iw5dY6L3wokGvXam8iHW+u4lEAqV8P3CQDpeyL2E1J2D2PRe3PQPNJaOO5yUbRp/HhQISTpj3/f
	tAR1Yo4C1k41LyePERcGVxTIqeFO/SRfrY9kIr9S5IzVOpS2W6CEMRf2Qlg==
X-Received: by 2002:a05:6871:7428:b0:49e:241:5fee with SMTP id 586e51a60fabf-4f513bb8e34mr885475fac.22.1796791726275;
        Tue, 08 Dec 2026 20:48:46 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm1266725fac.9.2026.12.08.20.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:48:45 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Ming Lei <tom.leiming@gmail.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Yoav Cohen <yoav@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH V2 3/4] ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
Date: Wed,  9 Dec 2026 05:48:17 +0100
Message-ID: <20261209044821.1293652-4-tom.leiming@gmail.com>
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

The block layer has supported logical block size bigger than PAGE_SIZE
since commit 47dd67532303 ("block/bdev: lift block size restrictions to
64k"), but ublk still rejects logical_bs_shift > PAGE_SHIFT.

Follow the block layer limit instead. BLK_MAX_BLOCK_SIZE is never less
than PAGE_SIZE, so nothing accepted before is rejected now.

'max_sectors >= PAGE_SECTORS' no longer guarantees that one logical
block fits in a request, so check that explicitly. Otherwise userspace
can trigger the WARN_ON_ONCE() on max_hw_sectors in
blk_validate_limits().

Add read-only feature flag UBLK_F_LARGE_BLOCK_SIZE, always set by the
driver, so that userspace can tell if the block layer limit is followed
before setting parameters.

Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c      | 21 +++++++++++++++++----
 include/uapi/linux/ublk_cmd.h | 10 ++++++++++
 2 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 2c592346bbad..38c057912af9 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -91,7 +91,8 @@
 		| UBLK_F_NO_AUTO_PART_SCAN \
 		| UBLK_F_SHMEM_ZC \
 		| UBLK_F_IO_DESC_SIZE \
-		| UBLK_F_SUPPORT_RQ_AFFINITY)
+		| UBLK_F_SUPPORT_RQ_AFFINITY \
+		| UBLK_F_LARGE_BLOCK_SIZE)
 
 #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
 		| UBLK_F_USER_RECOVERY_REISSUE \
@@ -969,7 +970,13 @@ static int ublk_validate_params(const struct ublk_device *ub)
 	if (ub->params.types & UBLK_PARAM_TYPE_BASIC) {
 		const struct ublk_param_basic *p = &ub->params.basic;
 
-		if (p->logical_bs_shift > PAGE_SHIFT || p->logical_bs_shift < 9)
+		/*
+		 * The block layer supports logical block size bigger than
+		 * PAGE_SIZE, and BLK_MAX_BLOCK_SIZE is never less than
+		 * PAGE_SIZE.
+		 */
+		if (p->logical_bs_shift > ilog2(BLK_MAX_BLOCK_SIZE) ||
+		    p->logical_bs_shift < SECTOR_SHIFT)
 			return -EINVAL;
 
 		/*
@@ -992,7 +999,12 @@ static int ublk_validate_params(const struct ublk_device *ub)
 		if (p->max_sectors > (ub->dev_info.max_io_buf_bytes >> 9))
 			return -EINVAL;
 
-		if (p->max_sectors < PAGE_SECTORS)
+		/*
+		 * One logical block has to fit in a single request, and the
+		 * block layer needs max_hw_sectors to cover one page at least.
+		 */
+		if (p->max_sectors < max(PAGE_SECTORS,
+					 1U << (p->logical_bs_shift - SECTOR_SHIFT)))
 			return -EINVAL;
 
 		if (ublk_dev_is_zoned(ub) && !is_power_of_2(p->chunk_sectors))
@@ -5043,7 +5055,8 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
 		UBLK_F_URING_CMD_COMP_IN_TASK |
 		UBLK_F_PER_IO_DAEMON |
 		UBLK_F_BUF_REG_OFF_DAEMON |
-		UBLK_F_SAFE_STOP_DEV;
+		UBLK_F_SAFE_STOP_DEV |
+		UBLK_F_LARGE_BLOCK_SIZE;
 
 	/* So far, UBLK_F_PER_IO_DAEMON won't be exposed for BATCH_IO */
 	if (ublk_dev_support_batch_io(ub))
diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.h
index 47b5fba9519c..2d0430d3f998 100644
--- a/include/uapi/linux/ublk_cmd.h
+++ b/include/uapi/linux/ublk_cmd.h
@@ -428,6 +428,16 @@ struct ublk_shmem_buf_reg {
  */
 #define UBLK_F_SUPPORT_RQ_AFFINITY (1ULL << 21)
 
+/*
+ * Logical block size isn't limited by PAGE_SIZE any more, and the block
+ * layer limit is followed: up to 64K if the kernel is built with
+ * transparent hugepage, otherwise PAGE_SIZE.
+ *
+ * Read-only: always set by the driver, and what userspace passes in is
+ * ignored.
+ */
+#define UBLK_F_LARGE_BLOCK_SIZE (1ULL << 22)
+
 /* device state */
 #define UBLK_S_DEV_DEAD	0
 #define UBLK_S_DEV_LIVE	1
-- 
2.56.1

