Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217496;
	b=TUMf8aqJ5Z+XjV3oGgevgmmcaqCrfa9epdpObb3SN2RKh7mV+vnVYhBe1IsZpjm6zzT9
	 SCyo5u4HW4D3JmWgxJFJYadC1JzkOKc5YwZwNbq0tPEFBR+2X0Ss5t+pnz0fDcxPu0boW
	 x48icMvNdDI1ivteIluEzaanVGvuPzV8NtOsF2AgJsMPVUf5OHCk/JLig4iiwZ8z/+n7J
	 XdqS+esE+S8uLzO5py4YCu8/5Ml9ub0jRsKr5fFyGsgjpsm22HTBjAcp9SlN1rStEHfO7
	 oFILvMgOhI3hxiGlDJGDpTyYn/ZHf/ZkHrw/hSSEFwaSq7GFdPv+cDwTzLCUBwj/U1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
	b=sRxOpDIEtoysuILUuNwGNp9tUxRF8l6K3vxjrNdJ8FuYk7Cfl3gtCLG5AfKLtd0s8CXO
	 zWQYiw/QN09Whc58Eb2miI23z8SSPJQhcMVPypEQB9RRgLxKJCdOiwClo/FzR8RxCMO46
	 4gfGXTnrlAbu6NhEfeVwSrpI0DWDxbf930hDMVcjhk8pY4vnlokwM35lLwCyoaNHgvRHs
	 wrJwf9PTIk3uN+BawmGZ5upszS6hn8Dss18McfEuMi7dS2arbY/BZNrtRVFHvUlK/o5kX
	 S5iq5dIgiDvWclOJYJdtxSSdQwI1ENLNOiTl048SeVBQzmiDThdYQBqZuWgo5pVNHHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRzi0SYh;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC29606A6A4
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 03:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC29606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LRzi0SYh
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71c6601d462so1110701eaf.3
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 19:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217495; x=1797822295; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
        b=LRzi0SYhesyAquZlJ8yKoRDv4X5EtNggn/142LEWIrYOSdgpWhT6eX9GrBl7Rpwqee
         8m3rzNwGbC09h3mC0jjxVlQ9ySCEcR1V374E1jbZkHx8+WzeCJUL2s51NLKS/mdbrMV/
         l0M+jVHsHlc+DIW04gZuo5zzQtm94cfqm9OUl+IW3SS2m1GRNASg2hKjk/tZAVPF17AY
         ppmImwbjs7bC73BDHzYQA4dt37FRWFZjRwsU3xIRcmIAL+iZV/Zij/c7FMFQzSqNmM/0
         8kxUpETcINxiAmWCdWMopiyGxp4kQsSJVlwiYQkbinM0mtSfiQxcOFz1IAswUhPkalvJ
         ftYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217495; x=1797822295;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6YNU7mOS54XaN+vsYtKqh23K6LTisd72iW1ACTWoB+I=;
        b=S5aLr0uFWT4C+hLjkeIjp38O3eMEMsroa7t6/jt4rBFPYynRuHcgJsRoRWijXy4XpM
         M8iVD6AG+4WQo4lYL9QfqfqHIhkMTQZs9Lj9HT8q7Wjs7bSHMFmAuiuExP+5ZF+ggVwY
         ynxZBICjuAVd9zazr4QQR1i9sXxKsQ3I9AuXwprhlSK11IsmsAKhAIzGJTDZh34t9O3a
         b9AhTCC0zpgqeDR26T4Rr/GfvMWcZQU8NhO8/zfrVa2AUAgjBsHYqkHP+3Pf4/4DozTC
         C4JH4NGU0rlGhODEpBnRlLtA4DP0NU7ROlvuiUwUSeDWq2ObjYL8VTarhLoxphTTZ/N4
         HylQ==
X-Forwarded-Encrypted: i=1; AL+hErFUtEqNYEtXlBGR5+Sh6EYNxsfvh0qC2nh7xJtWa2kzI/V539VPare8APBOpvUClRneiRo+gVs645f604oO5uY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MT7TJFGfFoNX00J7d4jCH9tivnX3wikAH0mGC9z78eD7/54oA
	Bj0WiYUlyBjeVkZqdZpW3O93g+IL3yMlYc7YEiI/d9g5Iph5AXnpanCTVwirXmnaa4Ml9PWilwG
	y3Z5baRxnR1xaQKECpLtYI0hxrg==
X-Received: from jafm23-n2.prod.google.com ([2002:a05:6638:8c57:20b0:620:1989:fc1c])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1690:b0:71c:2198:c586 with SMTP id 006d021491bc7-71c5fb50e44mr5530372eaf.27.1797217494063;
 Sun, 13 Dec 2026 19:04:54 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:44 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-4-souravpanda@google.com>
Subject: [PATCH 3/7] virtio_pmem: factor request submission out of virtio_pmem_flush()
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

virtio_pmem_flush() allocates a flush request, queues it, waits for the
host and returns the status.  Everything after the allocation is the
same for any request, so move it to virtio_pmem_submit(), which takes
the request buffer and its length from the caller.

No functional change intended.  A second request type is added in the
next patch.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd_virtio.c   | 74 +++++++++++++++++++++++-------------
 drivers/nvdimm/virtio_pmem.h |  2 +-
 2 files changed, 48 insertions(+), 28 deletions(-)

diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
index 3b8be79a20a0f..b99679611f5c8 100644
--- a/drivers/nvdimm/nd_virtio.c
+++ b/drivers/nvdimm/nd_virtio.c
@@ -138,16 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
 }
 EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
 
- /* The request submission function */
-static int virtio_pmem_flush(struct nd_region *nd_region)
+/*
+ * Submit one request buffer to the device and wait for the host to complete
+ * it.  Takes ownership of @req_data and drops the caller's kref before
+ * returning.  On a 0 return, @status holds the host wire status.
+ */
+static int virtio_pmem_submit(struct virtio_pmem *vpmem,
+			      struct virtio_pmem_request *req_data,
+			      void *req, size_t req_len, u32 *status)
 {
-	struct virtio_device *vdev = nd_region->provider_data;
-	struct virtio_pmem *vpmem  = vdev->priv;
-	struct virtio_pmem_request *req_data;
+	struct virtio_device *vdev = vpmem->vdev;
 	struct scatterlist *sgs[2], sg, ret;
 	unsigned long flags;
 	int err, err1;
 
+	kref_init(&req_data->kref);
+
 	guard(mutex)(&vpmem->flush_lock);
 
 	/*
@@ -156,23 +162,20 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 	 */
 	if (vdev->config->get_status(vdev) & VIRTIO_CONFIG_S_NEEDS_RESET) {
 		dev_info(&vdev->dev, "virtio pmem device needs a reset\n");
-		return -EIO;
+		err = -EIO;
+		goto out_put;
 	}
 
-	if (READ_ONCE(vpmem->broken))
-		return -EIO;
-
-	req_data = kmalloc_obj(*req_data, GFP_NOIO);
-	if (!req_data)
-		return -ENOMEM;
+	if (READ_ONCE(vpmem->broken)) {
+		err = -EIO;
+		goto out_put;
+	}
 
-	kref_init(&req_data->kref);
 	WRITE_ONCE(req_data->done, false);
 	init_waitqueue_head(&req_data->host_acked);
 	init_waitqueue_head(&req_data->wq_buf);
 	INIT_LIST_HEAD(&req_data->list);
-	req_data->req.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_FLUSH);
-	sg_init_one(&sg, &req_data->req, sizeof(req_data->req));
+	sg_init_one(&sg, req, req_len);
 	sgs[0] = &sg;
 	sg_init_one(&ret, &req_data->resp.ret, sizeof(req_data->resp));
 	sgs[1] = &ret;
@@ -245,15 +248,39 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
 		wait_event(req_data->host_acked,
 			   virtio_pmem_req_done(req_data) ||
 			   READ_ONCE(vpmem->broken));
-		if (virtio_pmem_req_done(req_data))
-			err = le32_to_cpu(req_data->resp.ret);
-		else
+		if (virtio_pmem_req_done(req_data)) {
+			*status = le32_to_cpu(req_data->resp.ret);
+			err = 0;
+		} else {
 			err = -EIO;
+		}
 	}
 
+out_put:
 	kref_put(&req_data->kref, virtio_pmem_req_release);
 	return err;
-};
+}
+
+/* The flush request submission function */
+static int virtio_pmem_flush(struct nd_region *nd_region)
+{
+	struct virtio_device *vdev = nd_region->provider_data;
+	struct virtio_pmem *vpmem  = vdev->priv;
+	struct virtio_pmem_request *req_data;
+	u32 status;
+	int err;
+
+	req_data = kmalloc_obj(*req_data, GFP_NOIO);
+	if (!req_data)
+		return -ENOMEM;
+
+	req_data->req.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_FLUSH);
+	err = virtio_pmem_submit(vpmem, req_data, &req_data->req,
+				 sizeof(req_data->req), &status);
+	if (err)
+		return err;
+	return status ? -EIO : 0;
+}
 
 static void virtio_pmem_flush_work(struct work_struct *work)
 {
@@ -262,8 +289,6 @@ static void virtio_pmem_flush_work(struct work_struct *work)
 
 	flush = container_of(work, struct virtio_pmem_flush_work, work);
 	err = virtio_pmem_flush(flush->nd_region);
-	if (err > 0)
-		err = -EIO;
 	if (err)
 		flush->bio->bi_status = errno_to_blk_status(err);
 	bio_endio(flush->bio);
@@ -277,7 +302,6 @@ int async_pmem_flush(struct nd_region *nd_region, struct bio *bio)
 	struct virtio_pmem *vpmem = vdev->priv;
 	struct virtio_pmem_flush_work *flush;
 	unsigned long flags;
-	int err;
 
 	if (bio && bio->bi_iter.bi_sector != -1) {
 		flush = kmalloc_obj(*flush, GFP_NOIO);
@@ -299,11 +323,7 @@ int async_pmem_flush(struct nd_region *nd_region, struct bio *bio)
 		return NVDIMM_FLUSH_ASYNC;
 	}
 
-	err = virtio_pmem_flush(nd_region);
-	if (err > 0)
-		return -EIO;
-
-	return err;
+	return virtio_pmem_flush(nd_region);
 };
 EXPORT_SYMBOL_GPL(async_pmem_flush);
 MODULE_DESCRIPTION("Virtio Persistent Memory Driver");
diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.h
index 0b90777d7658b..81082a4a215b3 100644
--- a/drivers/nvdimm/virtio_pmem.h
+++ b/drivers/nvdimm/virtio_pmem.h
@@ -43,7 +43,7 @@ struct virtio_pmem {
 	/* Virtio pmem request queue */
 	struct virtqueue *req_vq;
 
-	/* Serialize flush requests to the device. */
+	/* Serialize requests to the device. */
 	struct mutex flush_lock;
 
 	/* Complete asynchronous FUA flushes outside the submit path. */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

