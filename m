Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969713;
	b=OvI+Rg/yWvMlGthItmzUg0XxYtOnviBjr9ZX1i6cpiyRmXJpACnE0pLHOWm9L5ZvGCyi
	 YR5iTtBSd7QuzOblddsW/PICQvOqWUXfrvGTtxXnebAxqphhnIQMmZw/D00sG/JtMaiXV
	 X4MNLIgg3QPYtUr5WLCCx74AFSjdHrHxnNd9C5nfzsTOnyKj557TG3xss+JpYlCS2kBh8
	 LkYXm/6qJGgk0xkL1FEfw0xaR2AnEAY0MmHJqlWOU/44cXrMJB1L7X9brk6B7cXLUMv9c
	 I0wk2KK61GG0aZD7DlEuo7kFN9b/DXaPtk482qReW7g8OpBnPuIwRWfaDMTSQMRnrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
	b=A30xHx0KcVpgbFUbT3hbJnLHF3C1Haf78Io8Gv3p6bagyHN6Pq0OMbmc3o7hE80i411a
	 sZryZLIsxH39wTXAlZv+Nty99ZKQqrpmjusHZIIDEWn9st4Rd/MQnQQ7LwkhOFim0hv/0
	 6NORzMhia9Bm0KFLcu9Q1SFONqJ6e4BP5vyery3r+7RPDk8Brt+tctogk3FyyGGJzUOan
	 QythFNwPKlfBdBw8Ck4n+G5nfLLG+xRwVSLhWdL8OMeqF9zizRGY0yg7NusotM/wfmCJe
	 Dym/mtRaFQcU+LXX3io85kIK6YdwC3ju067wKCJaTAebFgFIcj33mtmxPXgiEURCKFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1ScSxWS;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A700606A6A6
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 20:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A700606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1ScSxWS
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1581541c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 12:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969712; x=1798574512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
        b=e1ScSxWS6Znj7cr1a79kOhx9jdYJd4AqWB9wNmDPIEXIkOEkbHmEnyBfeL7a90Wwub
         cYgbVUgK/M8hF09EIob9oFVXRFhQ47lTnjYIdccNbssR3V0Q1gEStDbUHJXUsRDwfmvR
         uJSjvNAIDlUy/KVOI2AzHXd36soAxBF/3yAuOhqYs83RinkXoTz1v/7T+dWvXGtFugwj
         cTniBm5V1P91QNzj4QAKFd6GyVNxf7PJhLt5nxgrRld0ZgnWv1dGFwUPvYYxAgtkm/S/
         ZltkOvK8KD6j3Sl0fYKH+ebHXiEfihk8J6ZBzVO8GgPoqQ99PnUN07i+j+p0xA0kLJx1
         pTCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969712; x=1798574512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dS1T/jLJNZYfkV1vpX30ljE/BpN98ve8CKrckfgCsS4=;
        b=GyVf6oqNIslBLWFeGCm5GYh9NfSshOb1T1Jt9MNxg+Vq5v/zicl37BdFoYhAX7bL4F
         V6CX/kp8SnCUosnai5o25VT/Oxzx98ggp9BzTyhCwL1LEbmUAL2F6DywcpMWMvAooo00
         uZ6gVgzkDSYLEsMxCxW8O2s1qhibfWxky8FE50SMyZa9V0whl3Yqz8tQ1GxLh2P6jHde
         1KJoaNqK0wbSP2G+SLUPg8Ab6OW8+UV4xkqniPOhgEbtDlvUtkjBmDI+PNf9jxQf7PYk
         N9e8/ViBy9m1LZPMUSXfhk1djUZXxKHc2Qoj7xh47lqj1WCxsOC0q6EnPAppIngtwgTz
         vYbw==
X-Forwarded-Encrypted: i=1; AL+hErHZqvFFjcPQv0YwLRMbti+C7Ec6ZyzPOYZhXBnCUAnwEBkdZAnKb4dQJKagqNsCIq+hF8EF3yBzIhdnyAFQiV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHaPFUAdSVd+S9ZuglJBUrBDPP1uAFhE72kNGHLrL0O2t5G0Oj
	d60SXr9hR5iQ/QkjmYzeAL9ADzdxNtBUsywxqr3smCVJA+s3oCsvxZ0Z
X-Gm-Gg: AZFdTZcG53JL/St1GH7VVpuOjtBOuDtf6zwZX1hTZP9AvT42P4ZnADnTVyV8jJSG1Cy
	lEXZMW3ZC1azL65foDFGtjXVoJuGDnwdaMQ3m1ukSLO+81QRcOyqonJqMFwn6krWVZAkqBKlTC7
	aIpxnQ0GDiv/ZftWNrATt4jAqOSuvRv5V07QtE08ptUv7FyxmJpzEQLG3jRoE2NXotsop5dJZ4d
	p4PPtKD24Dxn6BiLnYKm9e8uGJC3rc0s17N9txY99eCJliIhlHEVhyOtpm5Z1v1PFCR8ZNlbxOD
	MpMgUqMdQaC5rpvxKv3nqgTyXikcnrXyE8a9j1dxwqfisSxCoxfffHt2C4xLHmqD15QtYTIn99g
	aQiG0M6NzuqaxuxGsFWR03qzx2aWF4C88XXsCddhqQofXbFLw0OdJZPJn+A6Z7D6oYRUwSEhetO
	tvsCDuV6tf/q4o9fM7lA4wNDkULiwXjFQmNTBePaY1lasVy7UTSIzMxce5941A/7Tm9ujqp8zDQ
	9b0pE2xpicdLxYNIXWr9jXOU/zSDPq18evn7xeZ5BXtIOlh9eMVBeIyCQxOpUsOmXVRDPUUTXdL
	e4CWZHddUEzzdJPbnr0tr4MIJSMcQZS6K4pvo7aHEoYabCh7KoJ8+0362rkptJK3saskUo2QhRm
	LEn7wI/rsTDYudjr+kxTK6I+6ubx1vJ6bnV1tkMXEWAGyVagKjQRvJlBhKwZSIV9/jbc=
X-Received: by 2002:a05:7300:3210:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-38b2787ba02mr4485927eec.27.1797969712160;
        Tue, 22 Dec 2026 12:01:52 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:51 -0800 (PST)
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
Subject: [RFC PATCH net-next 3/6] inet_diag: add INET_DIAG_NETNS_COOKIE
Date: Tue, 22 Dec 2026 12:01:44 -0800
Message-ID: <20261222200147.131735-4-dave.seddon.ca@gmail.com>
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

Add an attribute carrying the network namespace cookie of the reported
socket, and emit it from the full, timewait and request socket fill
paths when the dump state asks for it.

Nothing sets all_netns yet, so no reply changes. The value comes from
the dump state rather than from the socket: a later patch reports
sockets from namespaces the dump holds no reference on, and reads the
cookie while the hash bucket lock still pins the socket in the table.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 include/linux/inet_diag.h      |  5 +++++
 include/uapi/linux/inet_diag.h |  1 +
 net/ipv4/inet_diag.c           | 19 +++++++++++++++++++
 net/ipv4/tcp_diag.c            | 10 ++++++++++
 4 files changed, 35 insertions(+)

diff --git a/include/linux/inet_diag.h b/include/linux/inet_diag.h
index 704fd415c2b4..ce9acfa5a4a4 100644
--- a/include/linux/inet_diag.h
+++ b/include/linux/inet_diag.h
@@ -43,8 +43,13 @@ struct inet_diag_dump_data {
 	bool cgroup_needed;	/* INET_DIAG_BC_CGROUP_COND present. */
 #endif
 	bool userlocks_needed;	/* INET_DIAG_BC_AUTO present. */
+	bool all_netns;		/* Dump spans network namespaces. */
+	u64 cur_cookie;		/* netns cookie of the socket being filled. */
 };
 
+int inet_diag_put_netns_cookie(struct sk_buff *skb,
+			       const struct netlink_callback *cb);
+
 struct inet_connection_sock;
 int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 		      struct sk_buff *skb, struct netlink_callback *cb,
diff --git a/include/uapi/linux/inet_diag.h b/include/uapi/linux/inet_diag.h
index 21f0d735fbae..0902e15bb363 100644
--- a/include/uapi/linux/inet_diag.h
+++ b/include/uapi/linux/inet_diag.h
@@ -170,6 +170,7 @@ enum {
 	INET_DIAG_SK_BPF_STORAGES,
 	INET_DIAG_CGROUP_ID,
 	INET_DIAG_SOCKOPT,
+	INET_DIAG_NETNS_COOKIE,	/* u64, in SOCK_DIAG_BY_FAMILY_ALL_NETNS replies */
 	__INET_DIAG_MAX,
 };
 
diff --git a/net/ipv4/inet_diag.c b/net/ipv4/inet_diag.c
index 34b77aa87d0a..4119283480e5 100644
--- a/net/ipv4/inet_diag.c
+++ b/net/ipv4/inet_diag.c
@@ -206,6 +206,22 @@ static int inet_diag_get_protocol(const struct inet_diag_req_v2 *req,
 
 #define MAX_DUMP_ALLOC_SIZE (KMALLOC_MAX_SIZE - SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
 
+/* The dump captured the cookie while it could still reach the socket's netns;
+ * the socket may have outlived it by the time the record is filled.
+ */
+int inet_diag_put_netns_cookie(struct sk_buff *skb,
+			       const struct netlink_callback *cb)
+{
+	const struct inet_diag_dump_data *cb_data = cb->data;
+
+	if (!cb_data->all_netns)
+		return 0;
+
+	return nla_put_u64_64bit(skb, INET_DIAG_NETNS_COOKIE,
+				 cb_data->cur_cookie, INET_DIAG_PAD);
+}
+EXPORT_SYMBOL_GPL(inet_diag_put_netns_cookie);
+
 int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 		      struct sk_buff *skb, struct netlink_callback *cb,
 		      const struct inet_diag_req_v2 *req,
@@ -250,6 +266,9 @@ int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 				     net_admin))
 		goto errout;
 
+	if (inet_diag_put_netns_cookie(skb, cb))
+		goto errout;
+
 	if (ext & (1 << (INET_DIAG_MEMINFO - 1))) {
 		struct inet_diag_meminfo minfo = {
 			.idiag_rmem = sk_rmem_alloc_get(sk),
diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index 4aa2020b8262..a9317eded2e0 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -226,6 +226,11 @@ static int tcp_twsk_diag_fill(struct sock *sk,
 		return -EMSGSIZE;
 	}
 
+	if (inet_diag_put_netns_cookie(skb, cb)) {
+		nlmsg_cancel(skb, nlh);
+		return -EMSGSIZE;
+	}
+
 	nlmsg_end(skb, nlh);
 	return 0;
 }
@@ -266,6 +271,11 @@ static int tcp_req_diag_fill(struct sock *sk, struct sk_buff *skb,
 		return -EMSGSIZE;
 	}
 
+	if (inet_diag_put_netns_cookie(skb, cb)) {
+		nlmsg_cancel(skb, nlh);
+		return -EMSGSIZE;
+	}
+
 	nlmsg_end(skb, nlh);
 	return 0;
 }
