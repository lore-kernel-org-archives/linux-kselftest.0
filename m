Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999365;
	b=I0i1VxJOzAdYu0N5aAA2s1smN6A/vACibrF09hrkhPTauWHqjFNwZLzjlTYflEXVZry7
	 oBdc8T+hxUCekht/RisXHcC9O5lc+1JCn5LxPZoZ98ai7R3ZTkjkfCV3iEclqlhoHffLR
	 eR3T38ww+51pc+2wpyXMqm6/EAoogZq3o2+i+9tDWDprsYssDBtHLSR5KfAujpxKpqz8b
	 xigCVzM6I8/Fq+lfuJ7DxsdxiG620QDF2rluJGnIoJzkMzWWCecacIIuzouHoqm5TwD8Z
	 v+4hynMgJPBQFjLfqCwtd8J3r9pGP4IBKTF/90YMND7JNtFd79obTHjNKAOaRf0TJfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aIRBaysvFTau8YgYmr5kg4oQ3sjvvfE/BgLd7FLh9Yc=;
	b=YJVNfbdHQNyjPwlbtuC5QK/AKaqi7jKBaiTgwKIqt/BVW185xZVW9qoGkZnqxbappZNi
	 LsLQvRqnLgMzJOF7vNy+SKwjZjOiGuBv87dQNshjg+Wiqvte1fwI17Qs6sawHUjUg0K3N
	 4VDEgKghOMLr6gQfa5yfNURAx9bVB40JSuYGzFTBIurePBl8S7seQL5xHWvlrx2oHST/Z
	 oIWIzqCk3OPCnCHLQdK62eVbSdriDUzLsrg44tk0Hg0jZkLZMWyzCAAiE6QZyJnDdqDNd
	 V1dHN+BDoMMBf9Y8Rib5YtfZASJ6yRnq49Cdv0dgwhKasF6PYB5MeuVK/DEUDMcjLaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqGEVZJT;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FB4606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FB4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqGEVZJT
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3863db981d4so13892915eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 16:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999365; x=1796604165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIRBaysvFTau8YgYmr5kg4oQ3sjvvfE/BgLd7FLh9Yc=;
        b=GqGEVZJTiMaKUMlKScdI0gg9aq0IiHaYssxNoEYSQ1v7sGkgVYHGdsRHWF5TzOdpV2
         Jphv5SXE9192C7ctHphIgUvEROL6WqKAxgtXHCElmUr1paadRTRIXherXAv6WDYaxear
         A08SSZggPZNL0/kJ3cvh5y3Hqa8mb1HB0PqA1egtyOB/ZdLNfAG9ms7fY2gWOT7snaPR
         /I2pcQqtiF2Cok1hLgJo8muTcjdmZFaYCLk8XVUYwGhHBASSKUlRgQE7PUb4TChHL/lz
         h3GCgrd4EB/nhqWg9j5gqbncF2+7OkuGWi7/DNDGF4STHyXFE7J98UOxyyEKhrFHwMzr
         Wqog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999365; x=1796604165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIRBaysvFTau8YgYmr5kg4oQ3sjvvfE/BgLd7FLh9Yc=;
        b=VINREe4bS5tGpSKWDjizfO3UzID2qEfBQxu2DQOSZGuA8qFi12xG1jdTPrc8WIeVO4
         6hrR/fVZnNEFoE0I65lRjLwTQ0w/LFuyN8O4fmeOUWmgXGvaD0Pevp3KueZKMh+T9Qc0
         uwFQSk8B5iDff7tWqQX4g/jq7GWAFDZBOdTWwJyMFGI4M403u87um7fapf7/S4lOOsn8
         RMhg490sMI1G3muitQBs3OjCsMc/aJYZptOwLxvFfiowO732ArHnDwEZirlOt61L/prS
         pwVUfp5Tnyd/inb4s0Kzueux4pd0WISKGfVblrUzCIrbT1/wlE/BOcreyihUMWafOotZ
         zwCA==
X-Forwarded-Encrypted: i=1; AL+hErEgH/loOLeq8WVSjzIcLeM65DSNpHEykC9+iTn+Wlluz3gkzcq6RFg1yHb7u0wSA43fRGCu6qumyCtE6j7KAdA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GDhBjot6NjzyWOQerv5VkoK+xdA945apyppR/J43eV2Jf4fGR
	AqBQu9BaIPOP35mYyNVTKyi9nowsHJJhaA7Y1nFCuJdwpPKAgI8qVpNj
X-Gm-Gg: AZFdTZeGonLqeow/GMpJWplQGnfjemqA9MB0Ma8X++VbiQO4oDTbYb/fsNCSZKwMayd
	8nNWsOsWmskZsURxm79zXGe0der5EDms5OPY6VbbfR8XBnid+HxRUe7emE4JRVAcY/aWHOwpmqT
	/jnJ17IEalwDbP4zHBVN7ZhqlWseY6zAclU6njT5smJ7eQIxy+xUdatCho4A1omJfcQHcq0b6Wg
	6avzB0hsYoqbPtAMuOzikkP2PI9D/55La7fJyb8fhtTvNrtNPdB6xl0SSlarDVa8GNgM7TLq9Aa
	SoCNS7vdPZwT6dqrMCFuee1RUkVd81MkntAPAew3B5T9H3jEC27ud42OIjzDVhzIC9/dBR5V4Ac
	pCVh9RvbvXQoZDwyeT4IzUGsOBymc5iRlMIPe/XgiyrZCK/jkCcJSKpTUfEhIY5E5JDN8rVmrel
	pP1VA9OLYB+DFZl4EWGAc2DHun6+VgaPd5vmM4Z5GhmFgIdUGjbPbBW/h/TXhFPKaTNiErEXyhb
	Q+02PEDjBGm7usNZGDa5AGeT7oxrlMnOIOoYgvTE9Jg0ZdowfWBDob9UUYz16kLsGsCOzs1gAEL
	Q18od1hNEciqCZfaJBGoUGHPnsibq67eok20Wl5OeFW7hvTHMwafrzkbESms28A4PNNqZb6Ro36
	CmcTjgHgtZDEBI4fuDHsPsrF+dGmG/qbvlxtVsg1lzCLxyQ==
X-Received: by 2002:a05:7301:da86:b0:386:d481:8160 with SMTP id 5a478bee46e88-386d48183aemr12912807eec.37.1795999364675;
        Sun, 29 Nov 2026 16:42:44 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm88014290eec.7.2026.11.29.16.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:42:44 -0800 (PST)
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
Subject: [PATCH net 1/3] net/sched: cls_matchall: return the new filter from mall_change()
Date: Sun, 29 Nov 2026 16:42:39 -0800
Message-ID: <20261130004241.4025907-2-dave.seddon.ca@gmail.com>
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

Return the new filter through *arg, as the other classifiers do. head
is always NULL at that point, so the RTM_NEWTFILTER notification for a
matchall add has handle 0 and no TCA_OPTIONS:

  # tc monitor &
  # tc filter add dev d0 ingress pref 10 protocol ip matchall action pass
  added filter dev d0 ingress protocol ip pref 10 matchall chain 0

With this patch it carries handle 0x1, the flags and the action.

Fixes: fd62d9f5c575 ("net/sched: matchall: Fix configuration race")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 net/sched/cls_matchall.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/cls_matchall.c b/net/sched/cls_matchall.c
index 6ece63b82775..52be7660b682 100644
--- a/net/sched/cls_matchall.c
+++ b/net/sched/cls_matchall.c
@@ -230,7 +230,7 @@ static int mall_change(struct net *net, struct sk_buff *in_skb,
 
 	tcf_proto_update_usesw(tp, new->flags);
 
-	*arg = head;
+	*arg = new;
 	rcu_assign_pointer(tp->root, new);
 	return 0;
 
-- 
2.56.0

