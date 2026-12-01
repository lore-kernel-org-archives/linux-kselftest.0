Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145403;
	b=l4hLlnSl9gZ/Zwhh/WV0k/PeSFRRCZERI4OpaquFK6k9Pmfb/VDyfswYQqiefrtYvKUz
	 MZdSqjX7wip/+7rFKv/vYHVUxvF3EYkR349iREaeF9Z1UTGuNO8pc3P61NZWGA/DgXOdk
	 yslsWuBCLrqDT+4we823Lwx2QtnUOF5mtfMkaOmqdYeY4Ft6HS1H2SGUw59g/8epx1zMp
	 4BTSTfvtSG31pRyn4mb39EAbEsXQoekLD5Ueti+s3+YVPa53O97NKsQrKD4kkIxTDQa9f
	 ofOrVyUPYTzzl3UXpZscDFFsxoszwdKW3uEbDqGnaHgZNbFChgo6VlZFMXkEhMM0+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145403;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=QKRZb0CtS3VfuBUFxFCSPqiUG41AsnZBOUI7vZVpe90=;
	b=XlULh92OpK/AqQFEMDFrdiz0pvabfg2VfIzdN0vgYHaMhVsLZTogabfEJyYPdz8+b24O
	 xCnBdnqKmho7E9DFoMq7jR25RWAq6cOMUqIZh/sTdY5Q6RGK6MF9wybM5Q1jRhd4du8TI
	 zRSUdRsP/uB9roFv584u92rUNNcE9wH+Z0cxmos087vLY7CrC02IISrfZPDJnxzzMrH7C
	 vvvHRWhmVrHwWSyZ2lp+Dyw+J7giqhJ+z0nnWJ+Y+VJBOEvJZB5TAAPBDK3hudkIwq170
	 ONAftUWJQyFUryqts5AKYNpI6nktUcXVOnC92ZFh0gKrJ8Wyl2SgyXaX1ryM46zFW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gEQ8QWXZ;
	arc=none smtp.remote-ip=95.215.58.64
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02478606A31A
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 17:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02478606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gEQ8QWXZ
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UpvmOX6EFKlzxamPB54cGsg3Jd81xo4cgjAtG2ND8Ss=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796145401; v=1; x=1796750201;
 b=gEQ8QWXZYB5jU9f1WLw8kWdMkIyNo8hO7f+tit5ojo6Tbt/hhDC7KIc3xnaazQ2lHdxvkHyC
 v0P8viE3Bk7LqTrSoB9U28lSxJIc3QGuOAx4trlM36TIG3bZvT2HsvU/xCtWSeySXuLOSW3Wztg
 h8eu8YxZhsv2hjXhmDwyqshs=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4cf38a889e8eb841;
	Tue, 01 Dec 2026 17:16:40 +0000
X-Mizu-Trace-ID: 4cf38a889e8eb841
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 01 Dec 2026 12:16:20 -0500
Subject: [PATCH v3 1/3] dma-buf: align large mappings to PMD boundaries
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-feat-udmabuf-huge-pfnmap-v3-1-144cc7a48f09@linux.dev>
References: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev>
In-Reply-To: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 "T.J. Mercier" <tjmercier@google.com>, Philip Yang <Philip.Yang@amd.com>, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Natalie Vock <nat@pixelcluster.dev>
X-Mailer: b4 0.13.0

A dma-buf exporter whose buffer is backed by physically contiguous memory
can map it with PMDs from a ->huge_fault() handler, which only works where
the user address and the buffer offset are aligned alike to PMD_SIZE.

dma_buf_fops has no ->get_unmapped_area(), so mmap() places a dma-buf at
whatever page aligned address the default allocator returns. A 4 GiB
udmabuf, for one, lands 616 KiB past a 2 MiB boundary, and then none of
its PMD-sized ranges can be mapped with a PMD.

Use thp_get_unmapped_area(), as filesystems that support huge mappings
do. It aligns a mapping that covers at least one whole PMD to the buffer
offset and leaves smaller mappings where they would be placed anyway.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Reviewed-by: Christian König <christian.koenig@amd.com>
Reviewed-by: T.J. Mercier <tjmercier@google.com>
---
 drivers/dma-buf/dma-buf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index c81c0e2ed4f87..2db3059824c71 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -608,6 +608,7 @@ static void dma_buf_show_fdinfo(struct seq_file *m, struct file *file)
 static const struct file_operations dma_buf_fops = {
 	.release	= dma_buf_file_release,
 	.mmap		= dma_buf_mmap_internal,
+	.get_unmapped_area = thp_get_unmapped_area,
 	.llseek		= dma_buf_llseek,
 	.poll		= dma_buf_poll,
 	.unlocked_ioctl	= dma_buf_ioctl,

-- 
2.43.0

