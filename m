Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564404;
	b=EDXJBPlj79NGXWnJU14SX/sI9cvLkoAprUuIgXluyoRWCNWkvrNMigadfg5JXGYsdZEk
	 +8DSWZ3yEnp7GExIWeJgssEgAlntg5kIps6IplkLGTBVgoTJEpNUk4cq+cpTLI5dcvXtc
	 RH/tuaO95MMcptIfaCrgKVaD6kJ1V0keW7uYyIR1lWjMp7S/+bxcBbO0dA5v6QCuEOAkv
	 /iUt7tc0PgqxHp1JE03ayvHVzFKCO6WZBdfdST96QfAzwSPtJ2RCobQfi9zbOMHM6itRN
	 Tw7gmHkobH1S5/WTnJyPagaZj7QWYxsdlVfNSW3lgz3DjNK1BncHhNBDsHPFqV5Ma0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QGFvLxFmLwdMf+SZ1936t7zMEYPHApkVhmhnNC99WbI=;
	b=LUZhbKkdKj3RDdLL2LSWcWMVCki7VLQvSiP246WvLJ5W53VKwwpzwY1WMcDaQbTS2RjM
	 Ce9sXWYtwJ07AcBq0xWnR0YVgDniO12ZNM8YliAEghLeNaQ0H+MLYRBMUoznRtVTj/kDW
	 3vucoHXeONVfpf7PRfJ6HFanVmQ0OFOt0emIRwJGafGcd6krzDyGr6KOIhubSBjPGw16r
	 uMfoTONF0tcRTy+Xsybc8uIR0LpwJAZb8AEBtVnCysL2yEYZPaq+4m/pqUvfRSTn2DTJW
	 gX9l0OS+kflwHFsOjx9vmggA4kodwMk9guy1luLUDo0yAfvakVMITdrbVxrQMTYbe9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebyTUe0K;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36ED2606A31D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36ED2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ebyTUe0K
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so3728383c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564403; x=1798169203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QGFvLxFmLwdMf+SZ1936t7zMEYPHApkVhmhnNC99WbI=;
        b=ebyTUe0K0lHFWjdXY7J8DiPu4Jl7jHLXwxDkoClpQKkHDyAbD7AmtFsnjgmJyr/eGF
         tsWDc5u0M+uMWQyoq4nCPvUJ4meITsB63AKD+psULsImxLd2Oucn+xOnSuyq2JW0f0qQ
         WpdC8i6+F7+q6N6YvRnsaPG3mPlqhB8o5KRJDt7NWqO0dtkVRaXSjZgtVA4513e60w+k
         Ib93Dh+wphEARMYKcL80oeBwVsk7Qyaq0HzGgzHat/AggbifXLRcugwxQGia1sfRNdTI
         EBkEW2f2ky00cGtSev3Y7hLOW8og0wDDrJ5+QFefdI1YGM0eYCDqQzEKSk4/cgBae56I
         4h3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564403; x=1798169203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QGFvLxFmLwdMf+SZ1936t7zMEYPHApkVhmhnNC99WbI=;
        b=ERYS47sm41QPEL30BG804fEUPQxfgiS9QTs3h+frhVdmwecNtJbl7pDdbeCTG5jb2T
         gZxCMJ/Ptqc3z5er8l96oaCixSXxi46SPU1ywUUI3EGMbPCCbi1tfndX2ybjGBLL3mtD
         Txn4RTpIsRc1GyMkATYzXDmS+s7FegI4fNUvwFYjghqDlX8OjLjMuKukhAIfQgUgPLW/
         6nAB44JTl4cvTXbjWLQy6hkrBsxlUT0Rmf6Sb6tXL0J8XNpxD7zSIcaqtM1fQ66EplGu
         XMAkIJQcwaQ4punHE6Oli4WIN/lcfiddE/idN+3sdzSEnWIp97r4oUnsKk9J2bWqQPG2
         sKyg==
X-Forwarded-Encrypted: i=1; AL+hErFM55GrdK3pY122FoHof1Yp/oWnIEzuJkF+SlpV41Lb24BYOQc8AJFsKoO65pP/iAVBeTy6tF+5ZXCWCJaaRVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAOiUHGG+iUPuiRwSQz5egi19VUv3ZWyjHfne8BQwT8J5j5zLY
	01Cr2PtMSi/aAgOfuJS/uJTDgXCftpxeiXCPZLPGVQhzr9IOPKUPoPTx
X-Gm-Gg: AZFdTZeNP0skjGwJpsZmcoxg0qx3orKDU68ROz5aWd1MLGifTdtuZ5GqwStBd5tnhEx
	wjOhZODqd+I4TMCk17LbW/YwSyAiShEVSqict1vcp2MervbXXSnVzbZ7TCS/2NvTe/SBRsvPmk6
	oUT0kDXlZ0wXsFcjVhue92mP2JwnyTmfLedK8qrbiG1oeq9MlFAsDDDIVp80HV+4CAwTPBWnRzd
	o3oFyN0+q31g8f7QDm+zlj9bkD3WL/UUxu3AO0yZut1moXPVYrLP06OyyP6AsLO/CDYA0ZPH5oK
	0fYKkTMZ7YSJDUQlc+L9Xb7G3d03mmJGQvRtQqtTxEzaYMbfM5pFB9OUKa7RaIRDrLVJOg5BLEG
	sXcSrENKw64kf505BWIgn08ZP1Mj0/DUwWwSG8+yeTxNnPFOZFr0OYpPFDIAakSzKdyIbETjw7m
	Pu5YzK+dIMkNefGDvr0kejvjrhqSeiSzMt+gPsptWs/rEFljyJ4xagTdIj96H7JOVa+mKwvdX1d
	w9Z9IU5hn0wmITmVSIhSUuS3Q59+scZA1lZBWGIeA/OCosZuUU/NwubYn0mGd6V33nlzFZMhnpm
	QG44RTeYkokQpLARrYRwbH7+WRoYa8yMqZndwFC4Fnk9239hTgIig29vVYHKODa7bwyh2mgf5l6
	ZKYBBmMLtQ+xVGQv/DNY+Bz2sl3duge4jeAYHNqWVpth2Opbg8EXfSyGc3BdlKO4=
X-Received: by 2002:a05:701b:60:20b0:1b7:76c3:b094 with SMTP id a92af1059eb24-1bc058c96d0mr4145248c88.3.1797564403017;
        Thu, 17 Dec 2026 19:26:43 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm22603638c88.14.2026.12.17.19.26.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:26:42 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: wangliang.w@bytedance.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	nicolas.dichtel@6wind.com,
	kuniyu@google.com,
	mschiffer@universe-factory.net
Subject: Re: [PATCH net v2 1/2] vxlan: reset destination cache on MAC migration
Date: Fri, 18 Dec 2026 11:26:33 +0800
Message-ID: <20261218032633.19198-1-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217122929.38361-2-wangliang.w@bytedance.com>
References: <20261217122929.38361-1-wangliang.w@bytedance.com> <20261217122929.38361-2-wangliang.w@bytedance.com>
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

Hi Wang Liang,

This is the same bug and the same hunk as my series, which has been on
the list since November:

https://lore.kernel.org/netdev/20261213152746.1354-1-ilskdw@gmail.com/

Its v1 was exactly this one-line reset. The Sashiko review of that v1
found that the migration branch also leaves remote_ifindex stale:

https://lore.kernel.org/netdev/179432251224.994134.6565482770882182020@kernel.org/

After an IPv6 link-local move the remote keeps the old output interface,
and every later packet from it enters the migration branch again. The
current version also updates remote_ifindex and offloaded as
vxlan_fdb_replace() does, keeps a "via" device set on a dynamic entry,
does the update under vxlan->hash_lock, and adds a selftest. v7 has the
changes Paolo asked for on v6.

The two series conflict in vxlan_snoop(), so only one of them can be
applied. Paolo, Jakub, how would you like to proceed? I am happy to fold
the IPv4/IPv6 migration in both directions from your selftest in patch 2
into mine, with credit, in the v8 I am preparing for the latest Sashiko
review.
