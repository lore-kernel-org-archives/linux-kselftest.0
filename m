Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417647;
	b=MTde4LBysagS0GZgI4RzX1keP/rK16lKTbbP7dhuTv9tfhuqOfjAcYHMCaPDHM/Jy+GU
	 lSeOgpz6N0+xZUqxxAQG94s+iJqtvVjojEbAvfurk8ml1lBcGkf9b4tySULzaKpYCgl4K
	 rHpEFVWa7uzXM/eKp1FLtyHrf5jOdvVRrjC8oBGUFl7SFvtJhxO7DlACcB2KZnNzsyMJA
	 TFYuzLOt1qfMllEg8xAa9HIgsQ2XUI9P8p9eVLM08h5RZBT6k6pbZszS39KxtcHtzafyu
	 omlwUxMITfaC2duhWQtLegpSsZL41bEeVvYVFkFJhEDLDVDHcROyRpG/TvHeGljicIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
	b=uosQtW43I5rch/rdEsRC64Re6re/FLQ4xqSh+tp2HQtNYPCCofH244XTHoTqbT+U1mlx
	 B4TYhwp8ooPuqxJ9XSLaWXQDUGWokzEpjIbv6hBJU4sTA5OrVpkSrn4NY7i8drdHAnRl0
	 hx/YQhjVwX5fIIgaLMiNIl/hx7ryja7xy6/tZp8zzCHOLAXTpnYGkjoZf6DgKqKkc+u1s
	 4QXRVeyotziHzMN7oA1B/f9nXHl/0izHxuTaFVHSn4ksuAtmVDiyvhndDl9ubMIM5KBkA
	 1ANMp1XM3oYrdE3Sq7v1tfq8QHKpn5yaSQv2T2MGuC5+/ZFB3iVXFbdMn39qS0aNWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hteEBqHJ;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1A2606A321
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 10:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1A2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hteEBqHJ
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921e7e4b493so19149516d6.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 02:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417646; x=1798022446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
        b=hteEBqHJxTIkTaX45SP+gkIJDRNhmRaqd05vIzPGIfKJL7swbdSX2JZQTloQHB71Eu
         yt4LvUqMTgJ12csdCemUBA4g/99TxZvAFIsk54LlJDIvAShcuXfRb0Gv4SiUdUdxVC4P
         8P4N4QpVYklqZeKx27SCfNMsXEfDVhjSEx2QLmNyNSBzKFvdO+ELK8t2WtKZEuRqb4mf
         +SaNe0Ikhvgvic5OVWLQphYBU6AZkkEochAxaRuiTPppItyHqLvxThWvMmSb9kIpiabo
         evfribneaYeecDhl4R2LBoBRu2EkQSyT+rimC5Tvea7mWzU8pMK2vBGC8gOYnnsyBKXQ
         9ojQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417646; x=1798022446;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4Myi4a5Lb69zbrEKTenxohTxBaJNsp/sRlCPR8yRS0=;
        b=1Usf0FKKDlPe7UlKJ5jXeecvZb69lSBYBw4laZhAXeV+sfeEW+shD2KWTtA1BdyAvL
         SGD1C7t4nptEqgs3iN/yZ7SlVjumAuG6KD7FOmVQFLAcYt9iG27nIqxHbzbq+OGHJl4F
         BIGjR8ZQMev0C8p5KimvWm4IUOD7YSP1ODzzahwMXgyvRGmeIZiz5WG0Rr7H/MOh7nci
         yd0bqK8tbYidEcuMUQ8Q4FtWu1H7yHv5jcWC5VJG883WIr/rWUEJtGoBUy/1NXCh6+51
         f5Vogzc1y3kui42vEUY4BQ2pciwZhQCzVRwsi0bW/EOD7TREXdUeBo+W2pkXepDI8rBN
         ZXdQ==
X-Forwarded-Encrypted: i=1; AL+hErGgZMuwpHljTxHfAwm1oETA5KmDrkr9l3TJqH6ukLpODRJGTsp0ML1kirI329n1hbuCPoouRrrEnyji7HBmS+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ZQdkrdFJdeMMi3TkVQQ7iYDjcJ4yJvxWqeQoz1+M2/necU/t
	0/6IvMYi+ldUapku0X4PGAr2h4nFMpKMaPLL83oo7C4UJ2CNq5C0tIHH
X-Gm-Gg: AZFdTZcteIQFAMV/uBtkM6AiQ1bxiWZIXiCsOIthrDkjQJ1vqPDsJhkuIhKTsBbVtbN
	chN9/q/Syl80bHWdlZYjJ9tcgvRZsm0+p6h/BRIig2Bk9J+gvg4uf2QmskKLYfzBjYilujgOkUk
	MnkNIu7NMl40hT6BQ85W3ZdDRTUQtD0w+tXgNazL2R87EoPutrbigwVglwiRj9GeL3nY6T1s6ZP
	QTCX6jPPRWLrhZtrzv9eQWryAnwODcO+icz7MwDRKNdZsEGn6rv6NsDkWi9VwopHDE+Bl7V4HvK
	MIIrUJEjZPdIhdVMDfZoTW/MaiXK1FTTNVTK0GJoPpEOjS5ViFDHghgjr0YMfZB7HQdpXDqM3oK
	M0PFyc5195k0+pMyEodSURkQQlE7AuQVpmnbJDnaYt0Ymp7E+/ll0fOmRehEM9j2cuxX4HEihEb
	DaQ4VEimhJuzY1txueN4BZSpvxWnShIFO4o16w040C5AbxVaxXhozsZG0Rpd/jcEcInsz0dHD6A
	6OdUNrJ2JIZLxgmvBO1Xznu+d0LO0C2nTbGcpkmGww7565Nomzt5ifz4IPPkbS5WMygOlkNelv4
	+sp8ToSisYt8AiEEHZNL+J4HROEVlCVpb/DUuROxBUGA+cdCTJMJ5LGOSK7S6haYHJEJn58M/sr
	q0bjQRw==
X-Received: by 2002:a05:6214:5d8e:b0:924:3054:ed3e with SMTP id 6a1803df08f44-924364cb9b0mr34970426d6.1.1797417646220;
        Wed, 16 Dec 2026 02:40:46 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.40.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:40:45 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v8 0/3] net: openvswitch: fix a feature leak on a failed change
Date: Wed, 16 Dec 2026 05:40:10 -0500
Message-ID: <20261216104013.2701388-1-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A failed OVS_DP_CMD_SET can change the datapath features even though
it returns an error. Update the features only after the per-CPU port
IDs have been set. The first patch fixes a separate issue: an upcall
must use the same features for zerocopy and padding.

LLM-assisted code inspection identified both issues. The failed SET
was reproduced on the unfixed kernel. The upcall race was not
triggered. The OVS selftests passed on the patched kernel, including
dp_features and dp_features_recirc.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: https://lore.kernel.org/netdev/20261127173039.ovs-features-v7-1-houminxi@gmail.com/
- Shorten the comments and commit messages following Aaron Conole's
  review. Use ovs_fail() for test diagnostics and fold the feature
  lookup into the check.

v7: https://lore.kernel.org/netdev/20261124145033.627044-1-houminxi@gmail.com/
- Clarify the upcall and reference counting comments. Propagate the
  add-dp exit status in ovs_add_dp().

v6: https://lore.kernel.org/netdev/20261118065435.2367014-1-houminxi@gmail.com/
- Split the upcall fix into a separate patch with its own Fixes tag.

v5: https://lore.kernel.org/netdev/20261115163134.3202677-1-houminxi@gmail.com/
- Use an empty per-cpu-pids attribute to test a rejected SET.

v4: https://lore.kernel.org/netdev/20261110174651.972936-1-houminxi@gmail.com/
- Report test failures outside the sandbox log.

v3: https://lore.kernel.org/netdev/20261108123424.2825403-1-houminxi@gmail.com/
- Use one setter for the feature bits and split out the recirc test.

v2: https://lore.kernel.org/netdev/20261107113403.797779-1-houminxi@gmail.com/
- Skip the recirc check only on EOPNOTSUPP and update the test config.

Minxi Hou (3):
  net: openvswitch: read the datapath features once when sending an
    upcall
  net: openvswitch: do not record user features when the change fails
  selftests/net/openvswitch: check that a failed set keeps the features

 net/openvswitch/datapath.c                    |  63 +++++--
 net/openvswitch/datapath.h                    |   4 +-
 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 157 ++++++++++++++++++
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 ++++++++
 5 files changed, 276 insertions(+), 18 deletions(-)


base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
-- 
2.56.1

