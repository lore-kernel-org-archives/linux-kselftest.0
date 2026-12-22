Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969712;
	b=nWHH9PUDqqP95YFK+sL6BU9M9pf4dhitj0Frynng/YReofkNt6tsggDuS4gLTjSLLhCL
	 /gD5vR1zm6E5m+XcoU6gtrqR9QPNze3a0nkohy8or7m2iHaa2hm4usy7HoK9gHcFuMZn+
	 WFzsK23fL7aLK9YwUi/97EqqDpmb+TyMll+29VVnV5XyOdo75wAtRxdDJdVk+uBRUFqMn
	 PbjkWWNLz+mv5H1liEfk61gQqT/OEDfdBBUih0rK63JLsz+uzfX+Y+P46Xzqt0bEtYmjH
	 wP3y0IgGBclshKPP+rE9RKQ2+jJnVGhUceDAHULVw5ja6M6Ygl6pBZX4ScsOIceOkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
	b=Br0ZbudrmT6Fgwse0s2o3WoCirWxwJetr1YmG3ws+X69YB3gAI272dh4A+hBQ6jzzdOf
	 09v79IJVVADE50JYF44sS6a4NSsJPvOZFM8UVx+YSXNIadtxsSTmnRqBWmE7+40WPy0af
	 MYkajwZm7V5n3psQhqv0jP6GCNgRK/PIpau0olgpi9NEiaP6b5nwKUlgjBvO9jRtR8YHv
	 lE4nuxjVMfRoqxpgk2rw46LMXMEfgYTrq+H8S9eY0VuhltsG1mnvkCpwLtGXeii/ILfoJ
	 WitwySf2EmrS6y5r9OyykWmDRG/VVxo5umfBeexYmnONaqwDTpiFiXOcMd38L+fV1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDKnMIKA;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E85606A692
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 20:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E85606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDKnMIKA
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so1020391c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 12:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969711; x=1798574511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
        b=JDKnMIKAlfMOD+2GDpsWhGmGLcwfx4AywXuJP/hmCkptO7Ou6bQTXK3kUPd1VQSWr4
         aDesGZlqB9+tryo/+P5MepLTFtfLOD6wsanbBs8pRchhpGfS0X21k8CC4GXW/7CzCMX2
         cKVx/SK3Qp5dKh4SUa8JX1HShBHuhINZF25QADMGeKpofTR06eq4/djR/gucbJYkMU76
         pm/Ei6iWkUPQMmBhWgrQLMxBT72p7AnCrdHEzCy5VfYE+hz9nmdbaFWmnfGDI9opBegB
         Su+DiGUh7u4ARadtTSKPOI2LJ/uePMbdeJqSum62ysvZh9zHfFchrwdlVZbW0Il3PgmL
         7AGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969711; x=1798574511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lok1Aq7KlOS3mSwl4N+UJFXEhzBHBYmeiHRW/Yh9+LY=;
        b=NOepl2cWDMAE/oi2S2ZfBU5D+Y9EEPhycKyqRM9+M78k4VE7lr2zfncd6wEBr/tY3d
         06n3tpiPwjUkeSKowzw2mmZs5p043l0YatzGuGY4tOMYl3UVLZIOQ78wDkldpEV8j74k
         K8qAYOEi9dCyhAfqceXpmnmM+rf+DolxKXPsIgz3bbs7gYRzpJ0MFoKWAyl11A8UtuwM
         0eo/V9hxfeFNs2kPMDawJ29F3aT/WFi2VokLjDVhQJ6dHWKcQlUkA9p5d+Ewamg2a87d
         ViNEilBNeam96/dilbkjlNcc5kL5+1ky0qjGyAiY8qDBxMJt8KTUV7ZEkOCk1bye2hav
         9qLA==
X-Forwarded-Encrypted: i=1; AL+hErH7SqKqz5XepCaSqyePPOh4pzqku6ATbQrrgnV6C6NVwM2vhkb+leF8KHTeC4ECW3UNA2QQnqX6JLp82JTkirc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn7drZ71S7e+yG1fkbDRYnZgk1KjSEyc+DpmsbqP2mwSdaHO1N
	LQyGlHD37/8apIKE9PDP8odQ9MajlMynt+kqBu3Zl1Si8Rrm10HGis0G
X-Gm-Gg: AZFdTZctEPqxjtWKdP1r1qfm6+UbXU7ZQv075loNR4o/lB6iuf7wURcPCo9o3dg2rra
	6TbpSx5rWgTdGD8/PshkbfrOdCpUVY9mTwWMZHEc1zgALrmJP8hsgetYQHxWeVo4tKOJmMNEqsH
	LKS7KGEE19CNaAFI5wVfoZxZfNt9JZDeFrTFvuvyVtYZy0APON/FczJe9l+uV38DHsGohRc4T2Y
	yD6a8MXAW3+5FMVn2OvQDOMp2AHv8Hjpm1fBlVd/W0/VoXu2MCrOyqh+zODrYBG62cbhLM8brhJ
	BSMb82QHkqctx/Oao62W7+MnRXEyl+hj7z1KdWIUcuSbvk9iC3S+2r+iOjlaoUYmRKHq9jSeOVP
	a2NMoyN4c1tc/+KA2hs3pLss9oOkbDSqlJaODpVydXgzygVWewiLwnfO1sXlkUeukSyXSUG2Irf
	GEM3T4pCADqCIlCt6/g5G55mbZ8YbnsHYWwmaHp4EcAnrv73AxReY9XU0AZ624gfOZPX0b5NJ9i
	YDI+1yFtDN0kid842sslnu1TslfRpg3LiuVBZdY01ZSS12XMatniE5KkYQG3oTwvs4yh2SzbHRl
	59yv68cqyMqDCiFQAfocIIOSKakzNV6Um7jVHwaFJsFFXlRpxTKlv8G42sZtyi434afKW2htZZ1
	oqCmUjrccYeDloBVPCUFch+rz1t/pHnRsW2mHZnbHwpRKGO7warjZcXikMCmR1IZNCRw=
X-Received: by 2002:a05:701a:cbd5:10b0:199:e38c:29a0 with SMTP id a92af1059eb24-1c9b83721aamr2682045c88.31.1797969711133;
        Tue, 22 Dec 2026 12:01:51 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:50 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matt Mathis <matt.mathis@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dave.seddon.ca@gmail.com
Subject: [RFC PATCH net-next 2/6] tcp_diag: factor the hash table walk into tcp_diag_dump_table()
Date: Tue, 22 Dec 2026 12:01:43 -0800
Message-ID: <20261222200147.131735-3-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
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

Split the body of tcp_diag_dump() into a helper that takes the
inet_hashinfo to walk and reports whether it reached the end of the
table or stopped because the skb is full.

A later patch walks more than one established hash table in a single
dump and needs both. No functional change: a completed walk now records
the end of the table in cb->args[1] on every path, which the next call
already treated as "nothing left".

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 net/ipv4/tcp_diag.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index 67a21b3cf910..4aa2020b8262 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -317,20 +317,22 @@ static void twsk_build_assert(void)
  */
 #define SKARR_SZ 16
 
-static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
-			  const struct inet_diag_req_v2 *r)
+/* Returns true when @hashinfo has been walked to the end, false when the
+ * skb filled up and the walk must resume from cb->args[].
+ */
+static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb,
+				const struct inet_diag_req_v2 *r,
+				struct inet_hashinfo *hashinfo)
 {
 	bool net_admin = netlink_net_capable(cb->skb, CAP_NET_ADMIN);
 	struct inet_diag_dump_data *cb_data = cb->data;
 	struct net *net = sock_net(skb->sk);
 	u32 idiag_states = r->idiag_states;
-	struct inet_hashinfo *hashinfo;
 	struct sock *sk_arr[SKARR_SZ];
 	int num_arr[SKARR_SZ];
 	int i, num, s_i, s_num;
 	struct sock *sk;
 
-	hashinfo = net->ipv4.tcp_death_row.hashinfo;
 	if (idiag_states & TCPF_SYN_RECV)
 		idiag_states |= TCPF_NEW_SYN_RECV;
 	s_i = cb->args[1];
@@ -542,7 +544,7 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 			sock_gen_put(sk_arr[idx]);
 		}
 		if (res < 0)
-			break;
+			goto done;
 
 		cond_resched();
 
@@ -551,12 +553,22 @@ static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 			goto next_chunk;
 		}
 	}
-
+out:
+	cb->args[1] = hashinfo->ehash_mask + 1;
+	cb->args[2] = 0;
+	return true;
 done:
 	cb->args[1] = i;
 	cb->args[2] = num;
-out:
-	;
+	return false;
+}
+
+static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
+			  const struct inet_diag_req_v2 *r)
+{
+	struct net *net = sock_net(skb->sk);
+
+	tcp_diag_dump_table(skb, cb, r, net->ipv4.tcp_death_row.hashinfo);
 }
 
 static struct sock *tcp_diag_find_one_icsk(struct net *net,
