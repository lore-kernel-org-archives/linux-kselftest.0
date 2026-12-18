Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561500;
	b=CAvpLAFL10vymR8REQvM9cCqoH3rxVUB+ERBJov3nty0gvKfqUv/jP3nl0PLD2OWa7su
	 +YRam4AmpFpiMKBYxF/7Mfifqwo83IHuxrjg6Pp/XqRm02HgshL4mq16ykXGMifIveBNh
	 uhX0MQRnHBaaZIjSHoBkgILLYAwilBoVGQ13kFDnHafHjNeB+3v4t0AaegxPKTuees0oz
	 gvlx5SkQHwXf67tAo1bT4q/cub89N0BnnYJCLs8spXCT2733R6fitp/5Xhny64kIo/K6D
	 X9Alh6VvlP2PgRhSmGLnvY0joiVTUQ7W5D1J/RU/ZXlfIEzbEKSrTJRcMcfknaHoDZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
	b=hHlJubC2zqX7PaeFqSpugWYgnd//F9mntnXsCiBgxIteQlsntX9ICS0Mo5do6Q2j3b8W
	 00OTRNy0m3paEvIXsTpwUH/SahaRRllYytQHMP7pwbLmBjwDhHoZu/iFqb6JqmvWbdY5D
	 2p5KNvrzZR7QtVlryLeP5uqVg+PKC5w83kFA31lT2YFDpX3HC9oHnPiCjI5ZF7H2gacLO
	 wBe5iI5aHwGpMeNNVclKX9Q9+qO0SoOLEf4m74TDBsjVRVZFR1BnAKgFQO7jkqq5w538d
	 w1QG7HEtMSuOsV6cPQmE5Ge2pnkbF5bZ0cBf+v0FMwbc88A3TUDdyVTDdAElVFASB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOLciTr4;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793DB606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 02:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOLciTr4
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso240704eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561499; x=1798166299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
        b=uOLciTr432tMQWdao3shIQuclY1f2cFykyvKUfsG4uJ4rov6C+qxw46UwakYoAXFiv
         usv/2vD+7mBJmha2j+q2EsKGlj0zJDKjMlI5X7He94avdKboNUbrrksQNil3F4Mn3xR/
         w5R2iSwgQsAVLwebwLominusDzyZi5ITt2PBu32M2b+CJXvRWVsYs4zxK8BbeDiozTXv
         UqETsklU8VGbjbyzupLRSvfBfHN4ePc1QN1W8wTAF9Z5Oj01tTvhMRk/Ww9yXIwCooI3
         bXGUM2KC2mbbeKFKT7KbhnM3zjtG/3vP9bhNMccE55nNM+BYkIgwyaMnmGgRp0F3zOx9
         FpbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561499; x=1798166299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HHq3ZxG7dTBn2AAn73WuWUjTgM2yr4pTDdLEC72P20Y=;
        b=HUz7ouAhn2FlYo2MrT8WvwPmF3HWaSIjINcyMctaRFu1V/M6oSZll+yph8y49T5lc3
         Zn8BG498CXZyzCyeLmMM+e49kdI7TjThYHBd0MYYv0yuiT4zxtya3gZBa5hNU9wqRFtD
         YEokl6dha5VJ8etr72WLSOSsaR15QQ/tbcL8kEAzxwbFKHEdsOh39Kh7loxSbyBaE0V1
         XwN7op/cwVBJjiyszOz85yLF+vQfz43ZSBQe0Q8MPCzRQqNynGrqbSWGw1crZKZprX4r
         7fFb5GXhwohZoZ6ri/o3p6jmmf1HGTJSCr3BngdU0X2EgVJvcUFCE6LbDuo/mWTG+2q2
         deSA==
X-Forwarded-Encrypted: i=1; AL+hErGVceWtkSx3tdGQPCxs+tO+IoMgYLZgChCNWqLZzc8FzTcIpSh4dXPnjKpzNlcz8n7Dte5wJMpDbKKQ6VHr/wg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrxFWZRmYNqwdRBtJwwiKQ6zfI1YIGhR79VpFM/mLFr/hJewSH
	a6YjPuZKboV6lYF7A8NlC5EPzW4uC3ZOr4tJHcI+Vcw+Y9Z6OBFGQirYsR3SclBZK5kbRg==
X-Gm-Gg: AZFdTZdvmGLcpmXi4KQtMCn9koRxFkxyY4y9eQFnKNYbVOaHY0PY1KMCQ7xfXX864uj
	MCRS9woKDpC8sWT1K/9jC2PzAPH7bcSi/ryMdmQRtl59NI6VlPpSyvsBEtpyT/myEBfbe0WWynq
	1CLKp+qcwKVLM1ZTVFgkxAG1b0TVf5nUcwZPdVw8rFUj01xnvKCOu2QRN7MST8q5hJeuHADlot8
	5XiI5thQwPUu6H2xSV9pKajwBmQ/e8N7O8nIjqVsgVTvy/UqSa9s9GKjisncV1dLGWEew/Dpb5Z
	uk5IjIWUNwnqlP/90man5j3y8Acfop6p4ffciLqwLppyoUhsIPaUBo1/ypmt0/eoITa2RH85TGp
	fDi/K0QvYSDSNMZcIqRatcQWTUH2weex1U6QZAVk+oE6ixetdkEDGg5hWjyTUzKJSnKoq8ObX+p
	psL9fRr2E4aOZW8muwKJtVRnXfi6VxEYuAmpmQcsLMDuoYabJJTo5ZRufcIlt5yUmVvgCNKqw/d
	t8leXCBKr9QvHfehxtdxe7fgunAIU827aW/dbT7Z52Ea/Y/BrhPyGRNgpkZk1Vv0/H5SKNOsI0o
	8SShuqGsLVsflBSWCWrHUCZAKm1IrO+prEGJ/jypNRLLIX/VLZe4Cw1XNhklj6aoWuTULyJqRrl
	EbbZ4rrO3MgL1YuerVZY7O6KbutOgprxvrlaNDoyAwVnTZ6L7
X-Received: by 2002:a05:7300:430c:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38a72629b99mr5647052eec.11.1797561498448;
        Thu, 17 Dec 2026 18:38:18 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26085568eec.1.2026.12.17.18.38.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:17 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Shuah Khan <shuah@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Ian Kent <raven@themaw.net>,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] fs/namespace: fix statmount() STATMOUNT_PROPAGATE_FROM root handling
Date: Fri, 18 Dec 2026 10:38:05 +0800
Message-Id: <20261218023807.81673-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

statmount_propagate_from() currently passes &current->fs->root directly
to get_dominating_id() instead of &s->root. This causes two problems:

1. Querying a slave mount in a foreign mount namespace via mnt_ns_id,
   mnt_ns_fd, or STATMOUNT_BY_FD checks peer reachability against the
   caller's own root rather than the target namespace root, so
   propagate_from can incorrectly return 0 even when a dominating peer
   is reachable in the target namespace.
2. Accessing current->fs->root directly without current->fs->seq
   synchronization was reported by KCSAN as a data race against
   concurrent set_fs_root() (e.g. chroot() in a thread sharing
   fs_struct).

Patch 1 switches statmount_propagate_from() to pass &s->root, matching
statmount_mnt_point(). Patch 2 adds a regression test in
statmount_test_ns.c covering all three foreign-namespace selectors as
well as own-namespace and chrooted own-namespace controls.

Tested on db76e4b3b62c in QEMU: before patch 1, all three foreign
selectors returned propagate_from == 0 and KCSAN reported the
is_path_reachable / set_fs_root race; with patch 1, the full statmount
and listmount selftests pass as root (and the new test passes alone as
uid 65534 with both TMPDIR=/tmp and relative TMPDIR=.), and 3/3 KCSAN
stress runs reported 0 races.

Jingbo Fan (2):
  fs/namespace: use the requested root for statmount() propagation
  selftests/filesystems/statmount: test propagation in a foreign mount
    namespace

 fs/namespace.c                                |   2 +-
 .../filesystems/statmount/statmount_test_ns.c | 331 +++++++++++++++++-
 2 files changed, 331 insertions(+), 2 deletions(-)

-- 
2.53.0
