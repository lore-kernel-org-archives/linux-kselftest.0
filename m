Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969715;
	b=1C0Vy/9+pn6vUv8H7LoWEU33XV2NbfQEmy9nVdMOQ40Ul+K2aJQaZi82tPgCENX8kczV
	 bRuTIKWYF2lUVDegu7yWm9rmyK451C6QOxpWOR03q0QME88C9vZOB7btpuRuse5wy+8JG
	 Vp8Eamup0U0RkA+EM0QlibB1og2Ff6jSzpkjF8zOVbp9TiXC4xjdZgZz8n0GX9lZePkc+
	 tr5WV2AOKTv6Au90H/PRE+gMdi/SUvHyj2DAcOcSqmOPWBRFGoyKHW/s3nIccWmBVA9Kz
	 cUETjOLXYFOkw4HWgDQ2whErGgLSDiMrhN/MXyAcQQ313zWyu7B7dF+h92auCuhs5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LjwBw4pZjuvkXDjaIQOHt/kLFnjgejGdYuU3j/hYMwE=;
	b=bz6/1i1sL67f5jXW+jk5g9f78jGRYg0fz6R7/YN0bdcXNoc7gG2Q5qJaU+6J2Hc9vZob
	 c+DvCBzkkwWSxLkDksWhe4qtybjEqgTGajRBLD+oyojFy6q8qV9sDpchFyorkKodcMhfS
	 exuWjxB1yge9m4hGemadcAmQ+tYIpWoyUQQAZn4yBCoYCabGFOuHOaXyGfBiFEBAPkGsi
	 fTHGbduQqAkH+6+oy+ALXwzhpD2h57EFUn7vzYDcLh3dYZTQUTXZ8fT/zucIKspzJekVz
	 j62/5jbDNvLca9KBYKv9aOzljm/i1a0+xAZGSkKp7TvJErSVtATT3HSwVUbfbFFjAPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQnXGvRN;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5CD606A6BB
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 20:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F5CD606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQnXGvRN
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so1394032c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 12:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969713; x=1798574513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjwBw4pZjuvkXDjaIQOHt/kLFnjgejGdYuU3j/hYMwE=;
        b=IQnXGvRNq693oUWYG6my2j2eC8KzOT9mmIEm9NrvNdCeCZieQTzcgEzyHOYabxmrxh
         e9WAcVHrvSEuAPbd2c2ZKBdZtUZvDc7Pt+7iBn6QLrTpc4erEr/W8G3QevATv5R/yadU
         C5HruE4vTkojIvg6hxPfpZlAy8GLNPe394wtSdeYD8PYGb0CJ8AH1GRsIOJR73PaQ6tD
         NUcSa0djlucTPE0l5u4B+ph71GlxMEQ5AsVu/8FEXq0q8EApbbIGO4iIMrnw4L0o2qtI
         uHOpV2t4q6Z/IvN78Au6coZrg5MNt8dHkm5QCkKRvpY1g50+C9qQyWel4z1zs9a3tuZP
         ZOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969713; x=1798574513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LjwBw4pZjuvkXDjaIQOHt/kLFnjgejGdYuU3j/hYMwE=;
        b=pTIYP32Lj1FrL9N4KPoz6BX5lCAt16zNfe5n90E+b6yJdo9fnT1ciVnH5lFCthbgCs
         SuZuWB4t3B0dKrWn/MNByQciSrpEkF4oYxD4475JoQOYrNkhFeq1g2WrAO9fwTOjLplN
         Fb1QKOqZpAKbH7DthNCHtN04HohEAX463A4ldZV3D4/pN4lGKHPSaGfRHZJm3CdRcYrN
         Sv/V7DtUdaRKEQ1GjI7tQHE+kQ0lX4UGyRTqFys2mwkUbmdfcfZRasckifzHzZpxica0
         YB5nmIWbQbdmA2L399xlNf51LHgv4GTuu2K5+2n1htDuDGuy0NCcdwkhsgv/lJtmBMMc
         Ebig==
X-Forwarded-Encrypted: i=1; AL+hErHUTqOAVNiVY3VmwSDaVNuJumkl4Na5qeQuqB5erEuAfZr79v7z7NLyPElz1NH6sXcsHiRuAl19zBNVi+/keWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ858RCe0wbALc9VI4V6h4JqTWGMMsoZWVu4o5NoUV8PWfEeNk
	BOFRnF52/7pp6xrx8BkwgZRHuZz+AcPGmNdemvBRtGwCXb9TQL6wYUWZ
X-Gm-Gg: AZFdTZfGhgV4sdyMA1lIurMeKm2BZSCAyegfBwDBii3fXZeBQm1+yjhnSe5LA5fKTsH
	TevdCkrcyXX14CgzFAw8QNHE2vjU4cdpMhNk7eumqhszMGZOxWGa8uA/9E35WVpE3xaXnQIs5WW
	O2OLo/zooZMYn7WlZcuSjuhsoFUsjpmiQ0XeKTXnb/gRReTPIUTKYSUX1KZclB8T2xhtcGjumo1
	w5UwEopu5XVScqOXiWRW0Wfb0zQItE+lXm+FejZqv6FPvCokuN65hARCW3hgaw4Jr4kOsJNcGdX
	5dvbpOoAW5Illo/MRZWXWlSDb/S90DmsV5bIdeUYtGlfgUgnwbqxjsorFl75nQ3ts3fp7E7ieDq
	rdqAUb5dPqK/oEoKXpULLMh191wboFRVyWdVQHHJq3uxkoE5BqUYHuGNaZYty74BrzcOa/cRhur
	sGRWxZJbCJ5UqhZjO9QrGGyqfCJMN9cDTejMwNHjrf2U6nz+br4yjME+TS/4mdblxZiAK55+VF0
	M8RS9GpCihSd5QWut+rSuRu2eWzmfT03xRAG0tnyFXQDcYN5pvhbAvYsiQ71PJ0hG55yZFmTHBc
	zjAQP7DH9UstugNZD3XoafkivaThRebj+PCIcQvWdKW+dwbcUbq1B2ZlZ0TG3ZgdMiXYJsSQfSO
	c5fF9vMy6+ZvX0BfHl6BPQ+64TmRowK4jOU2BrGzPgKcLLUcQX8EAMz//6o4k8nfR7l8=
X-Received: by 2002:a05:7023:e4b:10b0:1b6:2faf:17bc with SMTP id a92af1059eb24-1c9b6883ca8mr2858151c88.15.1797969713175;
        Tue, 22 Dec 2026 12:01:53 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:52 -0800 (PST)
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
Subject: [RFC PATCH net-next 4/6] sock_diag: add opt-in host-wide TCP dumps
Date: Tue, 22 Dec 2026 12:01:45 -0800
Message-ID: <20261222200147.131735-5-dave.seddon.ca@gmail.com>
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

Host TCP monitors discover namespaces through processes or bind mounts,
open a diagnostic socket in each, and revisit shared hash buckets on
each request. A namespace kept alive only by a socket can disappear
from those discovery paths.

Allow a host administrator to dump one address family across namespaces
on an init_net diagnostic socket. Check the opener and sender before
dispatch. Include the namespace cookie on every record. Reject device
filters and omit TCP-MD5 and ULP auxiliary data.

Use a distinct message type so an older kernel rejects the operation.
The local dump path ignores unknown request attributes and does not
require every flag bit to be recognized. Either extension could return
a successful local dump to a caller expecting host-wide coverage.

Limit this command to TCP over IPv4 and IPv6. UDP has its own socket
tables and diagnostic walker. Supporting it or another protocol would
require reviewing its iteration, locking and namespace lifetime rules.

Walk shared tables once. Visit private tables up to the largest
published ID at admission. A lower ID published later can be visited
if the cursor has not passed it. Resume a partial table at its ID, or
the next eligible ID if it disappeared. Release the active namespace
reference before returning to userspace.

tcp_sk_exit_batch() purges minisockets before namespace storage is
released. Capture the cookie under the bucket lock before filling the
referenced minisocket. For a full kernel socket, sk_alloc() holds a
passive reference. Take an active reference across its diagnostic fill
and skip it if teardown has begun.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 include/linux/inet_diag.h      |   5 ++
 include/linux/sock_diag.h      |   2 +
 include/uapi/linux/sock_diag.h |   2 +
 net/core/sock_diag.c           |  43 +++++++++++-
 net/ipv4/inet_diag.c           |  51 ++++++++++++--
 net/ipv4/tcp_diag.c            | 123 +++++++++++++++++++++++++++++----
 security/selinux/nlmsgtab.c    |   1 +
 7 files changed, 207 insertions(+), 20 deletions(-)

diff --git a/include/linux/inet_diag.h b/include/linux/inet_diag.h
index ce9acfa5a4a4..703805b8d38e 100644
--- a/include/linux/inet_diag.h
+++ b/include/linux/inet_diag.h
@@ -43,8 +43,13 @@ struct inet_diag_dump_data {
 	bool cgroup_needed;	/* INET_DIAG_BC_CGROUP_COND present. */
 #endif
 	bool userlocks_needed;	/* INET_DIAG_BC_AUTO present. */
+	bool dev_needed;	/* INET_DIAG_BC_DEV_COND present. */
 	bool all_netns;		/* Dump spans network namespaces. */
+	bool shared_done;	/* all_netns: shared tables walked. */
 	u64 cur_cookie;		/* netns cookie of the socket being filled. */
+	u64 net_limit;		/* Last private-table cookie eligible at admission. */
+	u64 net_cursor;		/* all_netns: exclusive lookup lower bound. */
+	u64 net_partial;	/* all_netns: netns cb->args[] refers to. */
 };
 
 int inet_diag_put_netns_cookie(struct sk_buff *skb,
diff --git a/include/linux/sock_diag.h b/include/linux/sock_diag.h
index 110978dc9af1..fcb6f43417bb 100644
--- a/include/linux/sock_diag.h
+++ b/include/linux/sock_diag.h
@@ -16,6 +16,8 @@ struct sock_diag_handler {
 	struct module *owner;
 	__u8 family;
 	int (*dump)(struct sk_buff *skb, struct nlmsghdr *nlh);
+	int (*dump_all_netns)(struct sk_buff *skb, struct nlmsghdr *nlh,
+			      struct netlink_ext_ack *extack);
 	int (*get_info)(struct sk_buff *skb, struct sock *sk);
 	int (*destroy)(struct sk_buff *skb, struct nlmsghdr *nlh);
 };
diff --git a/include/uapi/linux/sock_diag.h b/include/uapi/linux/sock_diag.h
index 5f74a5f6091d..bc6b258e0304 100644
--- a/include/uapi/linux/sock_diag.h
+++ b/include/uapi/linux/sock_diag.h
@@ -6,6 +6,8 @@
 
 #define SOCK_DIAG_BY_FAMILY 20
 #define SOCK_DESTROY 21
+/* TCP dump across all network namespaces, see INET_DIAG_NETNS_COOKIE. */
+#define SOCK_DIAG_BY_FAMILY_ALL_NETNS 22
 
 struct sock_diag_req {
 	__u8	sdiag_family;
diff --git a/net/core/sock_diag.c b/net/core/sock_diag.c
index f67accd60675..3ab0266daf11 100644
--- a/net/core/sock_diag.c
+++ b/net/core/sock_diag.c
@@ -224,7 +224,8 @@ void sock_diag_unregister(const struct sock_diag_handler *hndl)
 }
 EXPORT_SYMBOL_GPL(sock_diag_unregister);
 
-static int __sock_diag_cmd(struct sk_buff *skb, struct nlmsghdr *nlh)
+static int __sock_diag_cmd(struct sk_buff *skb, struct nlmsghdr *nlh,
+			   struct netlink_ext_ack *extack)
 {
 	int err;
 	struct sock_diag_req *req = nlmsg_data(nlh);
@@ -244,7 +245,9 @@ static int __sock_diag_cmd(struct sk_buff *skb, struct nlmsghdr *nlh)
 	if (hndl == NULL)
 		return -ENOENT;
 
-	if (nlh->nlmsg_type == SOCK_DIAG_BY_FAMILY)
+	if (nlh->nlmsg_type == SOCK_DIAG_BY_FAMILY_ALL_NETNS && hndl->dump_all_netns)
+		err = hndl->dump_all_netns(skb, nlh, extack);
+	else if (nlh->nlmsg_type == SOCK_DIAG_BY_FAMILY)
 		err = hndl->dump(skb, nlh);
 	else if (nlh->nlmsg_type == SOCK_DESTROY && hndl->destroy)
 		err = hndl->destroy(skb, nlh);
@@ -255,6 +258,35 @@ static int __sock_diag_cmd(struct sk_buff *skb, struct nlmsghdr *nlh)
 	return err;
 }
 
+/* A host-wide dump reads sockets the requester's namespaces do not own. */
+static int sock_diag_all_netns_check(struct sk_buff *skb,
+				     const struct nlmsghdr *nlh,
+				     struct netlink_ext_ack *extack)
+{
+	const struct sock_diag_req *req = nlmsg_data(nlh);
+
+	if (!net_eq(sock_net(skb->sk), &init_net) ||
+	    !netlink_capable(skb, CAP_NET_ADMIN)) {
+		NL_SET_ERR_MSG(extack, "Requires host CAP_NET_ADMIN on an init_net socket");
+		return -EPERM;
+	}
+
+	if (nlmsg_len(nlh) < sizeof(*req))
+		return -EINVAL;
+
+	if (req->sdiag_family != AF_INET && req->sdiag_family != AF_INET6) {
+		NL_SET_ERR_MSG(extack, "Only AF_INET and AF_INET6 are supported");
+		return -EAFNOSUPPORT;
+	}
+
+	if ((nlh->nlmsg_flags & NLM_F_DUMP) != NLM_F_DUMP) {
+		NL_SET_ERR_MSG(extack, "Only dump requests are supported");
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
 static int sock_diag_rcv_msg(struct sk_buff *skb, struct nlmsghdr *nlh,
 			     struct netlink_ext_ack *extack)
 {
@@ -279,9 +311,14 @@ static int sock_diag_rcv_msg(struct sk_buff *skb, struct nlmsghdr *nlh,
 		}
 
 		return ret;
+	case SOCK_DIAG_BY_FAMILY_ALL_NETNS:
+		ret = sock_diag_all_netns_check(skb, nlh, extack);
+		if (ret)
+			return ret;
+		return __sock_diag_cmd(skb, nlh, extack);
 	case SOCK_DIAG_BY_FAMILY:
 	case SOCK_DESTROY:
-		return __sock_diag_cmd(skb, nlh);
+		return __sock_diag_cmd(skb, nlh, extack);
 	default:
 		return -EINVAL;
 	}
diff --git a/net/ipv4/inet_diag.c b/net/ipv4/inet_diag.c
index 4119283480e5..21861fa71e02 100644
--- a/net/ipv4/inet_diag.c
+++ b/net/ipv4/inet_diag.c
@@ -20,6 +20,7 @@
 #include <net/ipv6.h>
 #include <net/inet_common.h>
 #include <net/inet_connection_sock.h>
+#include <linux/nstree.h>
 #include <net/bpf_sk_storage.h>
 #include <net/netlink.h>
 
@@ -348,7 +349,9 @@ int inet_sk_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
 
 	handler->idiag_get_info(sk, r, info);
 
-	if (ext & (1 << (INET_DIAG_INFO - 1)) && handler->idiag_get_aux)
+	/* Host-wide dumps do not export TCP-MD5 keys or ULP data. */
+	if (!cb_data->all_netns &&
+	    ext & (1 << (INET_DIAG_INFO - 1)) && handler->idiag_get_aux)
 		if (handler->idiag_get_aux(sk, net_admin, skb) < 0)
 			goto errout;
 
@@ -775,6 +778,7 @@ static int inet_diag_bc_audit(struct inet_diag_dump_data *cb_data,
 		case INET_DIAG_BC_DEV_COND:
 			if (!valid_devcond(bc, len, &min_len))
 				return -EINVAL;
+			cb_data->dev_needed = true;
 			break;
 		case INET_DIAG_BC_S_EQ:
 		case INET_DIAG_BC_S_GE:
@@ -902,7 +906,36 @@ static int __inet_diag_dump_start(struct netlink_callback *cb, int hdrlen)
 
 static int inet_diag_dump_start(struct netlink_callback *cb)
 {
-	return __inet_diag_dump_start(cb, sizeof(struct inet_diag_req_v2));
+	const struct inet_diag_req_v2 *req = nlmsg_data(cb->nlh);
+	struct inet_diag_dump_data *cb_data;
+	int err;
+
+	err = __inet_diag_dump_start(cb, sizeof(*req));
+	if (err || cb->nlh->nlmsg_type != SOCK_DIAG_BY_FAMILY_ALL_NETNS)
+		return err;
+
+	cb_data = cb->data;
+	/* Only TCP walks every table. An ifindex names a different device
+	 * in each netns, so a device condition has no host-wide meaning.
+	 */
+	if (inet_diag_get_protocol(req, cb_data) != IPPROTO_TCP) {
+		NL_SET_ERR_MSG(cb->extack, "Host-wide dumps require TCP");
+		err = -EPROTONOSUPPORT;
+	} else if (cb_data->dev_needed) {
+		NL_SET_ERR_MSG(cb->extack, "Device filters are namespace-local");
+		err = -EINVAL;
+	}
+	if (err) {
+		bpf_sk_storage_diag_free(cb_data->bpf_stg_diag);
+		kfree(cb_data);
+		cb->data = NULL;
+		return err;
+	}
+
+	cb_data->all_netns = true;
+	if (req->idiag_states & ~(TCPF_LISTEN | TCPF_BOUND_INACTIVE))
+		cb_data->net_limit = ns_tree_last_id(&net_ns_tree);
+	return 0;
 }
 
 static int inet_diag_dump_start_compat(struct netlink_callback *cb)
@@ -984,7 +1017,8 @@ static int inet_diag_rcv_msg_compat(struct sk_buff *skb, struct nlmsghdr *nlh)
 	return inet_diag_get_exact_compat(skb, nlh);
 }
 
-static int inet_diag_handler_cmd(struct sk_buff *skb, struct nlmsghdr *h)
+static int inet_diag_handler_cmd_extack(struct sk_buff *skb, struct nlmsghdr *h,
+					struct netlink_ext_ack *extack)
 {
 	int hdrlen = sizeof(struct inet_diag_req_v2);
 	struct net *net = sock_net(skb->sk);
@@ -992,9 +1026,11 @@ static int inet_diag_handler_cmd(struct sk_buff *skb, struct nlmsghdr *h)
 	if (nlmsg_len(h) < hdrlen)
 		return -EINVAL;
 
-	if (h->nlmsg_type == SOCK_DIAG_BY_FAMILY &&
+	if ((h->nlmsg_type == SOCK_DIAG_BY_FAMILY ||
+	     h->nlmsg_type == SOCK_DIAG_BY_FAMILY_ALL_NETNS) &&
 	    h->nlmsg_flags & NLM_F_DUMP) {
 		struct netlink_dump_control c = {
+			.extack = extack,
 			.start = inet_diag_dump_start,
 			.done = inet_diag_dump_done,
 			.dump = inet_diag_dump,
@@ -1006,6 +1042,11 @@ static int inet_diag_handler_cmd(struct sk_buff *skb, struct nlmsghdr *h)
 				   nlmsg_data(h));
 }
 
+static int inet_diag_handler_cmd(struct sk_buff *skb, struct nlmsghdr *h)
+{
+	return inet_diag_handler_cmd_extack(skb, h, NULL);
+}
+
 static
 int inet_diag_handler_get_info(struct sk_buff *skb, struct sock *sk)
 {
@@ -1057,6 +1098,7 @@ static const struct sock_diag_handler inet_diag_handler = {
 	.owner = THIS_MODULE,
 	.family = AF_INET,
 	.dump = inet_diag_handler_cmd,
+	.dump_all_netns = inet_diag_handler_cmd_extack,
 	.get_info = inet_diag_handler_get_info,
 	.destroy = inet_diag_handler_cmd,
 };
@@ -1065,6 +1107,7 @@ static const struct sock_diag_handler inet6_diag_handler = {
 	.owner = THIS_MODULE,
 	.family = AF_INET6,
 	.dump = inet_diag_handler_cmd,
+	.dump_all_netns = inet_diag_handler_cmd_extack,
 	.get_info = inet_diag_handler_get_info,
 	.destroy = inet_diag_handler_cmd,
 };
diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
index a9317eded2e0..2863ce402d7b 100644
--- a/net/ipv4/tcp_diag.c
+++ b/net/ipv4/tcp_diag.c
@@ -280,6 +280,29 @@ static int tcp_req_diag_fill(struct sock *sk, struct sk_buff *skb,
 	return 0;
 }
 
+static int tcp_full_diag_fill(struct sock *sk, struct inet_connection_sock *icsk,
+			      struct sk_buff *skb, struct netlink_callback *cb,
+			      const struct inet_diag_req_v2 *r, u16 flags,
+			      bool net_admin)
+{
+	const struct inet_diag_dump_data *data = cb->data;
+	struct net *net;
+	int ret;
+
+	if (!data->all_netns || sk->sk_net_refcnt)
+		return inet_sk_diag_fill(sk, icsk, skb, cb, r, flags, net_admin);
+
+	/* sk_alloc() gives a kernel socket a passive net reference. Pin
+	 * the net across the full diagnostic fill, including protocol callbacks.
+	 */
+	net = maybe_get_net(sock_net(sk));
+	if (!net)
+		return 0;
+	ret = inet_sk_diag_fill(sk, icsk, skb, cb, r, flags, net_admin);
+	put_net(net);
+	return ret;
+}
+
 static int sk_diag_fill(struct sock *sk, struct sk_buff *skb,
 			struct netlink_callback *cb,
 			const struct inet_diag_req_v2 *r,
@@ -291,7 +314,7 @@ static int sk_diag_fill(struct sock *sk, struct sk_buff *skb,
 	if (sk->sk_state == TCP_NEW_SYN_RECV)
 		return tcp_req_diag_fill(sk, skb, cb, nlmsg_flags, net_admin);
 
-	return inet_sk_diag_fill(sk, inet_csk(sk), skb, cb, r, nlmsg_flags,
+	return tcp_full_diag_fill(sk, inet_csk(sk), skb, cb, r, nlmsg_flags,
 				 net_admin);
 }
 
@@ -334,15 +357,19 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 				const struct inet_diag_req_v2 *r,
 				struct inet_hashinfo *hashinfo)
 {
-	bool net_admin = netlink_net_capable(cb->skb, CAP_NET_ADMIN);
 	struct inet_diag_dump_data *cb_data = cb->data;
+	bool all_netns = cb_data->all_netns;
 	struct net *net = sock_net(skb->sk);
 	u32 idiag_states = r->idiag_states;
 	struct sock *sk_arr[SKARR_SZ];
 	int num_arr[SKARR_SZ];
+	u64 cookie_arr[SKARR_SZ];
 	int i, num, s_i, s_num;
+	bool net_admin;
 	struct sock *sk;
 
+	/* Admission to a host-wide dump already required CAP_NET_ADMIN. */
+	net_admin = all_netns || netlink_net_capable(cb->skb, CAP_NET_ADMIN);
 	if (idiag_states & TCPF_SYN_RECV)
 		idiag_states |= TCPF_NEW_SYN_RECV;
 	s_i = cb->args[1];
@@ -367,7 +394,7 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 			sk_nulls_for_each(sk, node, &ilb->nulls_head) {
 				struct inet_sock *inet = inet_sk(sk);
 
-				if (!net_eq(sock_net(sk), net))
+				if (!all_netns && !net_eq(sock_net(sk), net))
 					continue;
 
 				if (num < s_num) {
@@ -386,9 +413,11 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 				if (!inet_diag_bc_sk(cb_data, sk))
 					goto next_listen;
 
-				if (inet_sk_diag_fill(sk, inet_csk(sk), skb,
-						      cb, r, NLM_F_MULTI,
-						      net_admin) < 0) {
+				if (all_netns)
+					cb_data->cur_cookie = sock_net(sk)->net_cookie;
+				if (tcp_full_diag_fill(sk, inet_csk(sk), skb,
+						       cb, r, NLM_F_MULTI,
+						       net_admin) < 0) {
 					spin_unlock(&ilb->lock);
 					goto done;
 				}
@@ -426,7 +455,7 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 			}
 			spin_lock_bh(&ibb->lock);
 			inet_bind_bucket_for_each(tb2, &ibb->chain) {
-				if (!net_eq(ib2_net(tb2), net))
+				if (!all_netns && !net_eq(ib2_net(tb2), net))
 					continue;
 
 				sk_for_each_bound(sk, &tb2->owners) {
@@ -449,6 +478,8 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 					sock_hold(sk);
 					num_arr[accum] = num;
 					sk_arr[accum] = sk;
+					if (all_netns)
+						cookie_arr[accum] = ib2_net(tb2)->net_cookie;
 					if (++accum == SKARR_SZ)
 						goto pause_bind_walk;
 next_bind:
@@ -461,10 +492,12 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 			res = 0;
 			for (idx = 0; idx < accum; idx++) {
 				if (res >= 0) {
-					res = inet_sk_diag_fill(sk_arr[idx],
-								NULL, skb, cb,
-								r, NLM_F_MULTI,
-								net_admin);
+					if (all_netns)
+						cb_data->cur_cookie = cookie_arr[idx];
+					res = tcp_full_diag_fill(sk_arr[idx],
+								 NULL, skb, cb,
+								 r, NLM_F_MULTI,
+								 net_admin);
 					if (res < 0)
 						num = num_arr[idx];
 				}
@@ -509,7 +542,7 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 		sk_nulls_for_each(sk, node, &head->chain) {
 			int state;
 
-			if (!net_eq(sock_net(sk), net))
+			if (!all_netns && !net_eq(sock_net(sk), net))
 				continue;
 			if (num < s_num)
 				goto next_normal;
@@ -534,8 +567,13 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 			if (!refcount_inc_not_zero(&sk->sk_refcnt))
 				goto next_normal;
 
+			/* Minisockets do not pin their netns. Read the cookie
+			 * here; the unlocked fill must not use sock_net().
+			 */
 			num_arr[accum] = num;
 			sk_arr[accum] = sk;
+			if (all_netns)
+				cookie_arr[accum] = sock_net(sk)->net_cookie;
 			if (++accum == SKARR_SZ)
 				break;
 next_normal:
@@ -546,6 +584,8 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 		res = 0;
 		for (idx = 0; idx < accum; idx++) {
 			if (res >= 0) {
+				if (all_netns)
+					cb_data->cur_cookie = cookie_arr[idx];
 				res = sk_diag_fill(sk_arr[idx], skb, cb, r,
 						   NLM_F_MULTI, net_admin);
 				if (res < 0)
@@ -573,12 +613,69 @@ static bool tcp_diag_dump_table(struct sk_buff *skb, struct netlink_callback *cb
 	return false;
 }
 
+/* Walk the shared tables once, then every private ehash. No netns reference
+ * is held across calls: a reader that stops reading must not delay teardown.
+ * A netns is published only after pernet init, so its hashinfo is valid.
+ */
+static void tcp_diag_dump_all_netns(struct sk_buff *skb,
+				    struct netlink_callback *cb,
+				    const struct inet_diag_req_v2 *r)
+{
+	struct inet_hashinfo *shared = init_net.ipv4.tcp_death_row.hashinfo;
+	struct inet_diag_dump_data *cb_data = cb->data;
+	struct net *net;
+
+	if (!cb_data->shared_done) {
+		if (!tcp_diag_dump_table(skb, cb, r, shared))
+			return;
+		cb_data->shared_done = true;
+		cb->args[1] = 0;
+		cb->args[2] = 0;
+	}
+
+	/* lhash2 and bhash2 are never per-netns; cb->args[0] stays past them. */
+	while (cb_data->net_cursor < cb_data->net_limit &&
+	       (net = get_net_ns_after(cb_data->net_cursor, cb_data->net_limit))) {
+		struct inet_hashinfo *hashinfo = net->ipv4.tcp_death_row.hashinfo;
+		u64 cookie = net->net_cookie;
+		bool done = true;
+
+		if (hashinfo->ehash != shared->ehash) {
+			/* First visit, or the netns we stopped in is gone. */
+			if (cb_data->net_partial != cookie) {
+				cb->args[1] = 0;
+				cb->args[2] = 0;
+			}
+			cb_data->net_partial = cookie;
+			done = tcp_diag_dump_table(skb, cb, r, hashinfo);
+		}
+		put_net(net);
+		if (!done) {
+			/* Resume this ID even if a lower one is published
+			 * later. IDs are never zero.
+			 */
+			cb_data->net_cursor = cookie - 1;
+			return;
+		}
+
+		cb_data->net_cursor = cookie;
+		cb->args[1] = 0;
+		cb->args[2] = 0;
+		cond_resched();
+	}
+}
+
 static void tcp_diag_dump(struct sk_buff *skb, struct netlink_callback *cb,
 			  const struct inet_diag_req_v2 *r)
 {
+	struct inet_diag_dump_data *cb_data = cb->data;
 	struct net *net = sock_net(skb->sk);
 
-	tcp_diag_dump_table(skb, cb, r, net->ipv4.tcp_death_row.hashinfo);
+	if (cb_data->all_netns)
+		tcp_diag_dump_all_netns(skb, cb, r);
+	else
+		tcp_diag_dump_table(skb, cb, r,
+				    net->ipv4.tcp_death_row.hashinfo);
 }
 
 static struct sock *tcp_diag_find_one_icsk(struct net *net,
diff --git a/security/selinux/nlmsgtab.c b/security/selinux/nlmsgtab.c
index 655d2616c9d2..9e2e3ac6a920 100644
--- a/security/selinux/nlmsgtab.c
+++ b/security/selinux/nlmsgtab.c
@@ -99,6 +99,7 @@ static const struct nlmsg_perm nlmsg_route_perms[] = {
 static const struct nlmsg_perm nlmsg_tcpdiag_perms[] = {
 	{ TCPDIAG_GETSOCK, NETLINK_TCPDIAG_SOCKET__NLMSG_READ },
 	{ SOCK_DIAG_BY_FAMILY, NETLINK_TCPDIAG_SOCKET__NLMSG_READ },
+	{ SOCK_DIAG_BY_FAMILY_ALL_NETNS, NETLINK_TCPDIAG_SOCKET__NLMSG_READ },
 	{ SOCK_DESTROY, NETLINK_TCPDIAG_SOCKET__NLMSG_WRITE },
 };
 
