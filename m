Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561503;
	b=DSS4g5fekTpSGz0w8HFsDgNmPvIPS9ycPu4Hla/UVEdZs/g2SGSSDYCINHVo5syQw3Nx
	 mpdM/s/hDokaNLqS5oGx8BbHrxGe50iwDPyEcbCrxkOIi6I7RAeprP8OnSk5hb7IYMtjf
	 Dl4LTGt2/t5hoW5d02IDshc9FXSYiKE5TKgAlFuuslETwmpZXxLM067xOKAr3LUoUk1vX
	 +45+5jKdzw8bJIkLvTThn/DT58BR+/lEcZ2ZVZvJC1XEKOuyI6CPUSBoobFmXrGzdZmQ6
	 fuEhi+fam/5HbsqJGn/iRwS7geONq/o/4XsmDhb76zUObGuO1MGv00TOjzKlY94jzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
	b=e/IgjlK+xUd5A3rV2S/cGmFxnyZVLtipM1QhOQPmB1ZWOnYx8phULXz2SzQXpXya6sUn
	 U/V3mxcBPdy5Dvw0/heMqOY8zfdV8mExc/tW7fTVJdZ9rIVs71RIIenIysKYBefNyJa3Y
	 2pgu49yvho8DefeX2B/O4vpA3fB5F0fo1pB5kAAj2gQSu2x3OYox7EsAfY0ueq4De7G1G
	 wVKwQNe/iDwJ+Rt8WCx62EkqZfnHw4M0YIlRd20sj5earTTZhcVwur+jbgWzs/92qZ+vu
	 w3F7KczDpKzfwNF4KHXjYYbLvzWRtxkSZIO16VVnYRVZB9Wj9A7on7rrZAoYyEoL+eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nreNDdDg;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA017606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 02:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA017606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nreNDdDg
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf7625cso2013291eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561502; x=1798166302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
        b=nreNDdDghI/D2kCuVx7zLquRH8RLiYJfa4Yqi4La7LeWIxrFF1b4shujH3V2fxSCTG
         cvMCvbosPZ5W1SaspH8k+oTHQbO6aYbQysrByvliALI6mViZGUZzOvNSFVfW5UbMBxVI
         R00HNqywvjDwYKlQzqSOjnNThLOscuGjPxJipC2QqXMnqxrzuJ7gCULIAM+MAvgTmGbg
         te168cpY9dfmA4MM02zNpi+w7b1d5VDcshY5Vz8WVocBiz5ZfitEtdaXGdFvCvgw4L/x
         P7AOht9dY0JLg1oBytDUB74tJsUvLh16ON82uvwzAQLfdsvVABCNaZijFnZzjt2vu7vG
         VHwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561502; x=1798166302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEyPn8v4Zu89iJeE74USKJsZLJFIWd4ezLoZW0dMqpM=;
        b=vHMMl9/kGgKcpjwdROf0OoFWtURNzTOTW3RC1NA2CGj+5whhiqBaZYUsSG88ZpIpRk
         56ZWkW3vtVWGVsPidouxi4jwr+e3KIZeDOpFR6IT00HXiKtfFG79yq/Eg7IrQS4weYhr
         Eqt7m02II+hxvIOjITQLx4zCFfLnqW10hgdb1jiVgGtjAmJngKmrX/OU1TyJjHUdV85g
         ErhxKno/erwvkPy3KCX16Lie0brTcLixeGggsk2idVN2uK7swjiCIH1YlD2eXfmfvA++
         KDSAItEb5dDfppRyp8plDSMiymrJjvRTYZFbNeP+9cmPaAhon6CC4ZD1T+66C+CM8iSv
         n2Lg==
X-Forwarded-Encrypted: i=1; AL+hErHsAy2+QQKUi15BfRt8aoJp+mvNlOY4pt4MONQZprvJY/ajpSrZjRkz/gGLpKq2WRbmfmMgvSldAz/9gHP8W3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSvcsWXe7JcbZ/LEhdAqua4Fivrt49kQNl03hD+yB0CyAJZwda
	i7CgyvoFOzExq+BBzWV0S911rZDDiiC4z0N7N6itZPIi7T1VCcKcLMwj
X-Gm-Gg: AZFdTZcDZAicFsat1VTApBZCYWP1MtX3WQGMP0Sn3NCb+npi2IhiF8+QjmL+x/beePN
	Fug3jDpjWMqscH5bLgUHe89bu4cIeoyHy0hbDcHmeXz0XeI5TDZbzPSNxdM5Icx/BvAj0iwV0+r
	cfqHy8I1h6rD4IDKNN3V71RfoYR0hXNe7lIr27Rqn9hiOmN934EtnjtpQ2ITWNxCbDWfknif5O9
	GJKho2p4VJGvxE/nztba+zqjEGQZpNiRBjzQEIIt0eT+NO/OzqpMTqDq1y4wLOjHabR6yAxomXQ
	kOg2q8D8E7ketgRlJtlnlxmghLQLaD6m74o63S34tEB9rGAuYPU4+k7EYOn9vlfamHvCu8KIer9
	odi0Yhq8leHzXdgOKgGMpk0FrXTRxzlodyndrUqGVm87bgL8RRY/NoQdiFln1fcNYK57hldtV7z
	YoR6tnl1c9jSWeyU9TLjRAKUY3dPz7Qpbi2T5knWiVigqwRos91cZLKezCgf/QOZFCtD2EIYQ/b
	tk4Nvx0ivHYYBfl4Ikni8SO9RDcrYMfBofGlA4mJfH/RKZ5/92vdaN9z/II3l4dw/zQY1y53v6q
	tgnFBc6KryACf1CrgDpOeDVrPKRgNn1TJPfZtKM0jTMrnu56gKt0FiAwLQt+DNEwpNh4V4Qb9vN
	8FM8sUJXMQanS+gNzI1AtMTGzBJ0=
X-Received: by 2002:a05:693c:2d94:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38a725857d9mr4161457eec.7.1797561501897;
        Thu, 17 Dec 2026 18:38:21 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm26085568eec.1.2026.12.17.18.38.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:21 -0800 (PST)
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
Subject: [PATCH 1/2] fs/namespace: use the requested root for statmount() propagation
Date: Fri, 18 Dec 2026 10:38:06 +0800
Message-Id: <20261218023807.81673-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261218023807.81673-1-fanjingbo1@gmail.com>
References: <20261218023807.81673-1-fanjingbo1@gmail.com>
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

get_dominating_id() looks for a representative of a dominating peer
group in the queried mount's namespace. Checking its reachability
against current->fs->root can incorrectly return zero when querying a
mount in a different namespace, even when a dominating peer is reachable
in the target namespace.

The direct access to current->fs->root also races with set_fs_root()
when another task sharing the fs_struct changes its root (e.g. via
chroot()), without current->fs->seq synchronization. KCSAN reported
concurrent accesses in is_path_reachable() and set_fs_root():

  BUG: KCSAN: data-race in is_path_reachable / set_fs_root
  write to 0xffff888005566c20 of 16 bytes by task 54 on cpu 1:
   set_fs_root+0xb3/0x120
   __x64_sys_chroot+0x187/0x270
  read to 0xffff888005566c20 of 8 bytes by task 1 on cpu 0:
   is_path_reachable+0x25/0xa0
   get_dominating_id+0x8d/0x130
   __x64_sys_statmount+0xe02/0x1b70

Use the referenced root already selected by grab_requested_root() for
this statmount() request, matching statmount_mnt_point().

Fixes: 46eae99ef733 ("add statmount(2) syscall")
Fixes: 71aacb4c8c3d ("fs: Allow statmount() in foreign mount namespace")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/namespace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be6d..9af816c67 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5568,7 +5568,7 @@ static void statmount_propagate_from(struct kstatmount *s)
 
 	s->sm.mask |= STATMOUNT_PROPAGATE_FROM;
 	if (IS_MNT_SLAVE(m))
-		s->sm.propagate_from = get_dominating_id(m, &current->fs->root);
+		s->sm.propagate_from = get_dominating_id(m, &s->root);
 }
 
 static int statmount_mnt_root(struct kstatmount *s, struct seq_file *seq)
-- 
2.53.0

