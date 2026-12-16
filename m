Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385312;
	b=DAAja3qMbKAtiSFGSv9KmyX0KgklXIweIiOZz3DwYitQpx9XJGSbLlil7fpJkCkwkHDm
	 iRvcibGnvXyNpzN7yTnxL0AKRcOiWo/0b+WT3OTLm8Bh2s24Ps+GSfeBOHBZNAufzPqn4
	 PqZKZivAaejJqC0wVwpBn7Ogc5eag4jaI8Uee4EF2/XchCljzhOIypCNjJgRnJG+KN762
	 wUIPlF/yp6nsnmgo8OhPorSSVRMIXhG+nuJNCn03BZIMIQ/wkxWv5khnUzmDdLJQD1N1O
	 zYZ3Rx9SHppcyHkqinVXvkdmPfdzAHsmbkrlloQ2Qg31wDDiVHObwMunTVfZNvhl/bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385312;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e0NOUT/f2Ddsgu3GQIqpRBT1GiDJQU0SvviBUs7ob10=;
	b=hxrCAY5TQbgvI8Y53ZuRk2lULRNtIgjlNoeqMWxPiXoYgI8bBZsss5n3MgHECG/uQtGs
	 GphDIFbOIw+ejIoPkO1LhzoZIZx85HpL6zoT4jdJZHcq1i0IAIFGJCQODltoIK3yWQizs
	 YmchBoGHy6HCquxt7GJNj/3XzBaNhW2lYUEMK6E4JTOjUHkw/HvEYmksh2i8EA6IXK7Ip
	 ZnhB0EHLC6NK1UjkJI6PyVQGJUOGvXED02tfNilW4xkkeOld3Q34Jp+jU7+wNAA8U/6zq
	 ab7enY+bpmyhfsFxa5kMvDloaD+/SHfI747aauiCPsGwqW4ThIMJGJQIIawln5XLkdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42925606A329
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 01:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42925606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93a40a9a01aso218399385a.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 17:41:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385311; x=1797990111;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0NOUT/f2Ddsgu3GQIqpRBT1GiDJQU0SvviBUs7ob10=;
        b=CCQ62Bkx2g/0Vch199ZSDEQBxoWCYt2Q00raZWV/P/uN2zRlSkL3HAz2VewrHEnEeh
         6lZaEwou/WjtvaHmwnJRUtApaEhAjjSOH4ObFKoJ7lp0IEch+sOn1shWtbNw52xzZeJ5
         tDVLE3bL+aXWsnbyPBJFMOfMVDmidQVDd04A8WmSIEwgwCqntCW88ZC5C+fjVw8Il2Z2
         ycHZkFoSZMfzW5lLixVdfqQlGzrofltEAh2p9ByypaVZ3PcXkbdMkWGp7pCw5oh7QBKh
         Wm/dVuIEv2GQHEzXSvxZJXSP9JIbmWPGDWx++65hkygk9mra8tpp8sh6+U6To8h7FCVh
         b6Og==
X-Gm-Message-State: AB4q+uFU4xpn+VArU8a5JofebPZ+a5a6N2eWH3v/IWAr3DJFV4GAlum4
	Id/ryykwo0L12SeqIrunYwtrpL9PU5Pq/ZoyU/NkzJmOCwrEmenZU4x3
X-Gm-Gg: AZFdTZfI4a8xA5Zt8A6Ix94OVW8LG9Jv9I+6FfR9dOQA03LRPaC6R2uv0mG9VdzBGts
	l/i7fLfgMqKlgruLW8Xmp5szAqC3YK5DSGmeqywwDRy3rUe0S8H5VVVYt4LGC64/f8kee2qPG6t
	5fkaYFk9KPjVOyeRlJLp2lKRt+Z6xRkP3stU0YqdiPlt9H1NqLoFr98/WXYrtLJ9QlJQAeJooxN
	q9yCaf9ClR4kz1Spb9NGpb2oIIxaEnjhjlg1lNYVqNDu3TQRGpaWvTTPDO5sPvphT441QwEM/Ao
	ug33eqohZjwBbmFVm/X60DGPe2qBL6uq9FOaylYiJpBRs6xOiCcAHn+Tw2j1G/zXBZASWGiLLIc
	MRYgeLL2FbGcXyIVwRWwGviuKal6Rdq2Ag+uY9KW6U8g3USKBhwZ2Cr1RpY5q9jrvJQ6vxib0MC
	R3GB5bO8za8wTeQTXFR2InZ+F8UM04AVpoko+uVaHpdnVWgSTZpNNICUGi59vXI8MAter/rhc99
	AyuNijS9+jlJtHqj1yWe4rRUbZUjCKEt1NzFre8tdvo2+Vw8JIK0cGEFdgxgYLyK7HkqbyZwotQ
	Z+8VpH/5AAq71lta5uk+Ahssccb0DOYz0h1YvSdISxFpssc7qmr0QFYwFm2dWUs9lbU6ulywcpa
	jzlTHJwTefqBmWsrWhh7PkdsBSK/3aW3boAISd6X+JElyrmz+te3dDauP7VlfE1ElT1skVviBow
	==
X-Received: by 2002:a05:620a:7082:b0:94a:68ac:6232 with SMTP id af79cd13be357-94d7bce0343mr98426985a.1.1797385311184;
        Tue, 15 Dec 2026 17:41:51 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26d6c1sm75230185a.38.2026.12.15.17.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:41:50 -0800 (PST)
From: Tamir Duberstein <tamird@kernel.org>
Date: Tue, 15 Dec 2026 20:40:09 -0500
Subject: [PATCH bpf-next v4 2/5] libbpf: ringbuf: Prevent missed wakeups
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-bpf-ringbuf-fixes-v4-2-4cf8b13d31ed@kernel.org>
References: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
In-Reply-To: <20261215-bpf-ringbuf-fixes-v4-0-4cf8b13d31ed@kernel.org>
To: Andrea Righi <arighi@nvidia.com>, Andrii Nakryiko <andrii@kernel.org>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Xu Kuohai <xukuohai@huawei.com>, 
 Bing-Jhong Billy Jheng <billy@starlabs.sg>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Daniel Borkmann <daniel@iogearbox.net>, Song Liu <song@kernel.org>, 
 Jiri Olsa <jolsa@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
 Shuah Khan <shuah@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, David Vernet <void@manifault.com>
Cc: linux-kselftest@vger.kernel.org, Andrii Nakryiko <andriin@fb.com>, 
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
 Andrew Werner <awerner32@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6840; i=tamird@kernel.org;
 h=from:subject:message-id; bh=Sl4gl0oX8UiEzapaj0OIELW6TeWEX3bL9ZsN+8yubb0=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKb/w7Z2nzK3Cs/mJ8+cuxaaYCEVp9jb7/V8+bvPnLy
 mu7VDZt7pjIwiDGxWAppsiSKHpob3rq7T2yme+Ow8xhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6BjrGDFycAjDVP2MZGTbzsKhy/XFi3t1h0H2YaQ57pLTwoydbQlUtGR2cdnPpRTMyfDG6Iml
 085iY+YyeXYu6fqyMbzQuFFsuefao7vfdn+zteAA=
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

The ring buffer consumer lacked portable ordering between publishing
its position and checking the producer's. Both sides could therefore
miss each other's updates: the consumer could wait despite a queued
record while the producer skipped its wakeup notification.

Use compiler atomics and __atomic_thread_fence(__ATOMIC_SEQ_CST) to
order the shared-memory accesses. The generic tools barrier fallback
can be a compiler barrier and cannot supply portable StoreLoad ordering.

On arm64, the old tools helpers used STLR/LDAR, which ordered a release
store before a subsequent acquire load. Compiler acquire loads can use
LDAPR on RCpc targets without providing that extra ordering. The full
fence makes the handshake independent of the selected acquire
instruction.

Fence after publishing progress and before checking for more records.
Also fence before bounded and callback-error returns, so a later
invocation completes the handshake. Retry a busy record once after the
fence; its producer could otherwise commit it and skip notification
based on the old consumer position.

Document that bounded consumers and callbacks that terminate consumption
must drain before waiting again.

Fixes: bf99c936f947 ("libbpf: Add BPF ring buffer support")
Reported-by: Andrew Werner <awerner32@gmail.com>
Link: https://github.com/aya-rs/aya/commit/e2cf734490bc188bcedb1eac92d23d81123e42cd
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/bpf/20260614015716.945AF1F000E9@smtp.kernel.org/
Reviewed-by: Eduard Zingerman <eddyz87@gmail.com>
Signed-off-by: Tamir Duberstein <tamird@kernel.org>
---
 tools/lib/bpf/libbpf.h  | 23 +++++++++++++++++++++++
 tools/lib/bpf/ringbuf.c | 36 +++++++++++++++++++++++-------------
 2 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81016..f629011776d8 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -1543,6 +1543,11 @@ struct ring;
 struct user_ring_buffer;
 
 /* Callback-based consumption is unsupported for BPF_F_RB_OVERWRITE maps. */
+/*
+ * A negative return stops consumption; non-negative values continue. Stopping
+ * can leave records queued without a new readiness notification. Before
+ * waiting for readiness again, consume until no records remain.
+ */
 typedef int (*ring_buffer_sample_fn)(void *ctx, void *data, size_t size);
 
 struct ring_buffer_opts {
@@ -1559,6 +1564,20 @@ LIBBPF_API int ring_buffer__add(struct ring_buffer *rb, int map_fd,
 				ring_buffer_sample_fn sample_cb, void *ctx);
 LIBBPF_API int ring_buffer__poll(struct ring_buffer *rb, int timeout_ms);
 LIBBPF_API int ring_buffer__consume(struct ring_buffer *rb);
+
+/**
+ * @brief **ring_buffer__consume_n()** consumes up to a requested number of
+ * records from a ring buffer manager without event polling.
+ *
+ * @param rb A ring buffer manager object.
+ * @param n Maximum number of records to consume.
+ * @return The number of records consumed, or a negative error code on failure.
+ *
+ * Reaching the requested bound does not establish that every ring is empty.
+ * Records can remain queued without a new readiness notification. Before
+ * calling ring_buffer__poll() or waiting on ring_buffer__epoll_fd(), call
+ * ring_buffer__consume() until it returns 0.
+ */
 LIBBPF_API int ring_buffer__consume_n(struct ring_buffer *rb, size_t n);
 LIBBPF_API int ring_buffer__epoll_fd(const struct ring_buffer *rb);
 
@@ -1641,6 +1660,10 @@ LIBBPF_API int ring__consume(struct ring *r);
  * @param r A ringbuffer object.
  * @param n Maximum number of records to consume.
  * @return The number of records consumed, or a negative error code on failure.
+ *
+ * Reaching the requested bound does not establish that the ring is empty.
+ * Records can remain queued without a new readiness notification. Before
+ * waiting on ring__map_fd(), call ring__consume() until it returns 0.
  */
 LIBBPF_API int ring__consume_n(struct ring *r, size_t n);
 
diff --git a/tools/lib/bpf/ringbuf.c b/tools/lib/bpf/ringbuf.c
index 78fcb3df243f..4b4e73b50c30 100644
--- a/tools/lib/bpf/ringbuf.c
+++ b/tools/lib/bpf/ringbuf.c
@@ -270,17 +270,17 @@ static int64_t ringbuf_process_ring(struct ring *r, size_t n)
 	if (n == 0)
 		return 0;
 
-	cons_pos = smp_load_acquire(r->consumer_pos);
-	do {
+	cons_pos = __atomic_load_n(r->consumer_pos, __ATOMIC_ACQUIRE);
+	for (;;) {
 		got_new_data = false;
-		prod_pos = smp_load_acquire(r->producer_pos);
+		prod_pos = __atomic_load_n(r->producer_pos, __ATOMIC_ACQUIRE);
 		while (prod_pos - cons_pos > 0) {
 			len_ptr = r->data + (cons_pos & r->mask);
-			len = smp_load_acquire(len_ptr);
+			len = __atomic_load_n(len_ptr, __ATOMIC_ACQUIRE);
 
-			/* sample not committed yet, bail out for now */
+			/* Retry a busy record once after publishing prior records. */
 			if (len & BPF_RINGBUF_BUSY_BIT)
-				goto done;
+				break;
 
 			got_new_data = true;
 			cons_pos += roundup_len(len);
@@ -290,20 +290,30 @@ static int64_t ringbuf_process_ring(struct ring *r, size_t n)
 				err = r->sample_cb(r->ctx, sample, len);
 				if (err < 0) {
 					/* update consumer pos and bail out */
-					smp_store_release(r->consumer_pos,
-							  cons_pos);
+					__atomic_store_n(r->consumer_pos, cons_pos,
+							 __ATOMIC_RELEASE);
+					__atomic_thread_fence(__ATOMIC_SEQ_CST);
 					return err;
 				}
 				cnt++;
 			}
 
-			smp_store_release(r->consumer_pos, cons_pos);
+			__atomic_store_n(r->consumer_pos, cons_pos, __ATOMIC_RELEASE);
 
 			if (cnt >= n)
 				goto done;
 		}
-	} while (got_new_data);
+		if (!got_new_data)
+			return cnt;
+
+		/*
+		 * Order the published consumer position before the next
+		 * producer-position load, whether below or in a later invocation.
+		 */
+		__atomic_thread_fence(__ATOMIC_SEQ_CST);
+	}
 done:
+	__atomic_thread_fence(__ATOMIC_SEQ_CST);
 	return cnt;
 }
 
@@ -412,8 +422,8 @@ struct ring *ring_buffer__ring(struct ring_buffer *rb, unsigned int idx)
 
 unsigned long ring__consumer_pos(const struct ring *r)
 {
-	/* Synchronizes with smp_store_release() in ringbuf_process_ring(). */
-	return smp_load_acquire(r->consumer_pos);
+	/* Synchronizes with the release store in ringbuf_process_ring(). */
+	return __atomic_load_n(r->consumer_pos, __ATOMIC_ACQUIRE);
 }
 
 unsigned long ring__producer_pos(const struct ring *r)
@@ -421,7 +431,7 @@ unsigned long ring__producer_pos(const struct ring *r)
 	/* Synchronizes with smp_store_release() in __bpf_ringbuf_reserve() in
 	 * the kernel.
 	 */
-	return smp_load_acquire(r->producer_pos);
+	return __atomic_load_n(r->producer_pos, __ATOMIC_ACQUIRE);
 }
 
 size_t ring__avail_data_size(const struct ring *r)

-- 
2.56.1

