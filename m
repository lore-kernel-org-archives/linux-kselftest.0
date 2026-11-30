Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999367;
	b=TizFaiW+OgyoQnmbLr0MfYxO0pz+pl8Q+pYIOfPDsLLvpkDR4Ci08GTGQk/poNG4zkNW
	 RaGvFcC2XU4iTUpzSma6bJcHzU3U8L0IufDartSNtMtrpE2yMndAZTSUyojhtfFKzO3ku
	 ki9jCH2SJP4MFYLN58jexG9NCTzJLnYmkrOTqybzQqPff9A6cHaGIuiW7oUG0oEOMSbe/
	 0+eWrTMfeoS4GUzTZ5EpIyJsF6n+65PKEXUQrbHAKGOCD6ULWeVK6qjgrzJKXnbJmjwNr
	 /Oo53N5qBxeEgLf5L3m8rNSVY6DebIdJBExLtB7Q/3eJsD2R+sycsCHv0pxcueNPeyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mBuo/Picn8KCtOuHU8i2DX66ONBRBONLHRMknwVdRTo=;
	b=QLGZ26PA6Pgkb5YfaqRIt9eFl8AvUE4Om2jbUeZlek3SqgO88GWDL3hehEP0SJDl9XGF
	 3hAXsf5VSjR6I7gd7njRK89MRjwJmyrhPR4Zs83/Z2O29JvEDz8Q6o1qKQi4ooEcldOnE
	 AkT9pyb6l8ZXeoEk2vgxKuAozIqMMAnf5InUCKSMGv76yobV9vtSqwJLyf9NVYidWWQli
	 43xiyI5bG/1o7g1nPZBkcnWW8fbqVvwO5SPWhZCtHeNIH1erJdjpmp0uFmRVWzBEfgvP/
	 YgbK42s2y/aMnQjUrQUva9yjP9S1vi9As4O7YpC6ga0FvLALfhdU/RKYC5w7MvjteHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGOhm+c8;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D817606A333
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D817606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGOhm+c8
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2358892eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 16:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999366; x=1796604166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBuo/Picn8KCtOuHU8i2DX66ONBRBONLHRMknwVdRTo=;
        b=IGOhm+c8kXi6P/hvIuutVUieqF6XxIIWfJMyr5OIJ/Vc5A0q4K+lCil2FnycbdJj8v
         x20eZZrFHC+z6YTW7o5oYUDknyyzNZWZdFxvL+iIERqauc9Bwflu3Tb0NrFMmSD8x8mX
         wGcoTl7msLqrxrU80rQMOqVR5Pcay6tqZerbrLuMVLpQeZCJlK7xhERAQOMboMySvsRZ
         Bz3AUb92hdZsP9nkF8X1/C6WyrJvkJtOt2o41eub/zLCRABmQJpu243QhvIS9SpBh2Zk
         bBhyXL576tvn1sULsxbSQnhtOYo7Z5a8tE/KsfKOj2Vrb6zFLAtb+17KBBRC0wetGn3B
         pyDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999366; x=1796604166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mBuo/Picn8KCtOuHU8i2DX66ONBRBONLHRMknwVdRTo=;
        b=YI3dQG6XMDQ4BtbRhTEAySnJZyhu4BUfhQwRmXKs1a76vxqXxPFVZoQ48+u6RcQqol
         06DwKxzOvyCPg8g1L/hOFV0zfDVDhW4WJd9vYC6X2rX0MuaL1MC/zucqHfHBzQ6NDE7X
         BmiFqlDt1t5PP9f63Sd2rXU9Ev7UHFtrAUn1VZGIcWn67KmtUg2eb8t223p9C51AmDFC
         EKwZK/NebnPnzN171gaTR3p5qx13Zdh+bjjr9XAQh/agPnoJJe946zyXCaxJCAe8Ro2z
         dUx3Xd+gEVF1To6+c80xmD/ixE8/VddZYrAXhU7EX6Od3cK+Fz2OhuSntDNfL7fXaI8a
         wZ0g==
X-Forwarded-Encrypted: i=1; AL+hErEFxG2lcR5c4ZQGJwoHhJK+7mF3T//3vWQgVq02PPqZqYAsNJi7KGq4ViobXh+fa3eK3v5EpgD31K3/1/A8xlA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cDCu1TxnWhmiXvIQdX4IevvbXfTgUPzuIGgHwXxcGFc3DzAc7
	kbmDSJSOC8OBTtEQFtDUdXdOXA6hSBe9lJN98jyciV+p8RiEyry5w7j0
X-Gm-Gg: AZFdTZcFWApo9b0GZPC1J+vTJDOzl/CAJLpT9LwZHLWTi8/GT+iZbaK0nsGWFIOZtua
	2Vk1RMsQZirDg6Hi0xzOLcHztDlZ2IgkPFZ6dVG7X6igYi+2dzN3rYJ++auWeyuyMZ760cLlaBE
	4MNEqTWxDvif882euGUxIu6QMJZCZLpqE7KxCyY9eyNAnjZpCHvA43G+OUYasAeEJku5AOOGRjy
	rsAs+erMNJum7YgHYFYnI0lPhrtwNN27yAwg8LoPAlpwKdpcPAeEb0cOSojCr20hdBktZSY3zam
	LoraqJxBFcp6otFjbp10qtJ8A0CTDusSCsmayogVphXzqRLb052KL2oSDHYfqfRPfwDaeN/csdZ
	B6LXYsfrSS/9hHQbiKWm5Vve8099twKG9jhjHPibFAfJ5wonTwfrV0TnWNJiciLi7mcvFuJlzA7
	jzt4UB3wBchSmL/JRIhaP5/USambT+ewPd6I1HZ6FrvR1mg8Ri2ruX1c0wKZbX7E3yunLdm5DLL
	9+XrpEtyO7c2kS/4v6FVQLuoOxdz+c+IO6xjwkQEENwVTddMMP+dgjo4uVjzLdMsKeuM0arBikZ
	4xHPLiKhEwLAZHcalhCsL56B69Qe5ynJciv1K80tiK/Pr860ey6QFiejOGh0GngXZQ8D0WAS3Yp
	fufe9TI5YU8g0cEsxNmi4NSBJEeR7RjyiBP1qJ+SUZDVFQw==
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr24888610eec.9.1795999365768;
        Sun, 29 Nov 2026 16:42:45 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm88014290eec.7.2026.11.29.16.42.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:42:45 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yotam Gigi <yotamg@mellanox.com>,
	Thomas Graf <tgraf@suug.ch>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/3] net/sched: cls_cgroup: return the new filter from cls_cgroup_change()
Date: Sun, 29 Nov 2026 16:42:40 -0800
Message-ID: <20261130004241.4025907-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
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

Return the new filter through *arg, as the other classifiers do.
cls_cgroup_change() never sets it, so the RTM_NEWTFILTER notification
for a cgroup add or replace has handle 0 and no TCA_OPTIONS:

  # tc -echo filter add dev d0 ingress handle 7 pref 1 cgroup action ok
  added filter dev d0 ingress protocol all pref 1 cgroup chain 0

With this patch it carries handle 0x7 and the action.

Fixes: f400923735ec ("pkt_sched: Control group classifier")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 net/sched/cls_cgroup.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/sched/cls_cgroup.c b/net/sched/cls_cgroup.c
index 28701d3916b8..521901d8538c 100644
--- a/net/sched/cls_cgroup.c
+++ b/net/sched/cls_cgroup.c
@@ -119,6 +119,7 @@ static int cls_cgroup_change(struct net *net, struct sk_buff *in_skb,
 	if (err < 0)
 		goto errout;
 
+	*arg = new;
 	rcu_assign_pointer(tp->root, new);
 	if (head) {
 		tcf_exts_get_net(&head->exts);
-- 
2.56.0

