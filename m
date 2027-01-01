Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788218;
	b=z4uNLKgLm5Kqa2Cx/PEgTtDnI6h2Ydk5TSAeNV05vUA7LNdghb35dZk9qEFkfCVy1J6n
	 4RKRDjvLijil5R+UPggv0WX+onvfKfJhDp2IYmYKuWxi0eiG4YEy6rzLdLXWIdb8064Hg
	 NVgUo8rVybZPqFO4gTixXUoPGzo0bz9JCRC1jAQ57fjyPZbD8DYS4clbAid+Xysh3gMGO
	 d2knHgiHxmXv5F+9y4T48qVqO6sEs/4Fpa3gQfDJGgFuAs3dmO701H6cB0My/sqthtyPY
	 PZM0uvcyJlnI7zs5+0iYTkJwTCUXebGPXD4/hshCXOEgqmdzruKAQkQoOYdKCzsGNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BU9XDmshZsqVB1OLTTsNBu8mWvSX0uprN4LwcaqJTaw=;
	b=jNnNlZLcP+B9M8U7umK6pzoKJ9tI8XK15uSFctmC7jhamNN39VsE1oVMGtN1BtbcM4Wh
	 E8esoDcozd4goVUxnTREyvBcw3m8w9jNLCLt4OuPPnbszhvRGfgGn9Y2kS1akUmGVvKTD
	 FbEc5nuEkfCVH8kQ63vbg547OJ9eo2xNbfex+bCEumchdo4ZaFGem6/CcDnejpo1fsnDx
	 7w1whf16dTrzFCQax6Jcf2IStrXJWZMmjqKoGd1XR2oBilmPoRavb2opyp39sfb2LtsaW
	 AJmg1tMPz0PKReuhtbqqTuAptHJZXANpb4eP2vjzM1yfOC2vsOG3yXq/o3jtm08M0zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOmL0kz+;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D976C606A687
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 07:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D976C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOmL0kz+
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f47a86637fso43236705ad.1
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 23:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788217; x=1799393017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU9XDmshZsqVB1OLTTsNBu8mWvSX0uprN4LwcaqJTaw=;
        b=NOmL0kz+qxl00V0X1XgHlXuop+9kJHazk56kjpCk91KvcMTUcwcitp/pKUcpyN619q
         eFESg6ZQFfNj7tmXY0eOrrVOuQ77tT6uY8Vpu+dZ+jkDhKsJhJ3a1t9JzLulN+kwG43x
         gq/BE8ZAL/LBgmMhU4DyAviBrjSijJMYah5EBSTsTp8T+ir5b5e0Ukx1zOK8ludzG9Kc
         kTKh7plpnFK3DSiz835J8S+zn28aEcFWJr0OxEr9UUZp4U0gGE6fI8SAh1gTZrG/RmX8
         hh9K6vE68yjABVhpX3WbJ/EnyuEjVK0fchiJ15CFPIZeKzwrikbSrGw0GDD8FiGTlae+
         BWSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788217; x=1799393017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BU9XDmshZsqVB1OLTTsNBu8mWvSX0uprN4LwcaqJTaw=;
        b=NRsmQx0p2RBPw9PmhpSG4jXNzv10BgtlnvHXAn7hxHQ5vnYDwTK4+Hzdhc+c06gJtR
         MGkSMdmJBFRgtAzdSyIiI5LOggRulzUlsBGOnwTfiFMcJGkh1kTRLAbT+CQW3jKo5GL5
         bw4lapvV+ftVe63HaMKKE3IZVW/r+ykcjoA7VazkWpF3s52+jiRXq8sa7v3pBILe2U8z
         qk2xHT88c/Rsy/lHcPcT7qi0DTNccbq2zqeezjOzanv+Hm2jjmaryeIKsRNceld9CXKo
         CNoAxXZukd6uB14Mjn9DiIgFHQMp5RC41KoTlwK0K5g3EfSm7TsRd8YhO0Ap9QlvdDZU
         rutA==
X-Forwarded-Encrypted: i=1; AL+hErG2aqjOA2GOV2aVoEczdtALL0El4muZyaAspar0+gg/S5MUFLDHP9BYQTUVt7imp/P28gNxSvs+NL6XpvmKgAg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVFwkh8FMl2zM7I7Qc6g/PCrEL9FW5CV2DP4ib0Z30Pkdr2+ye
	KkjYy4s6jJuNGCDnfI7kRXm3n0+wGh3JbtNeTC+3QGXXaOstbLEci4fh
X-Gm-Gg: AZFdTZeEEI05YUIlulRyE2hGXf78WpupRizyM3sDBNoed2F52x5LliMsOcFkTsV5gr3
	+t5ahfUjOhQNnw4xZDiMrZw+jVMkyCptO93ZkOnYQ6StE4Ht8aFPvljNCgOJsu/zSOIzfrOnBjj
	+DEf0eFgqNd0fukMQl7cBQ0VMmZ+GOnO+t/bVK/68R9R7tDl+e+JS5L4WKQjqB4818zIajx6jMH
	D5QPWfnEgoSOHTb97vBr4XMh9sZwjlW/7OLTheKBO3sYj1zDjgbNlaLpeR2vOOsGABlEWYoE1sQ
	9RD8F1Pvu0f9nSnhb+DZ2bCQt2dIAOldokT7iOv+knAUmlIwyhtXlZ3mEWKa8mcnicGhW4GsnOi
	5dY5Q0IjcIUX6iNxnAiYw7vFZk5bJ6xqceC8HXqV9oecyOcWvIHy/YuDys9NTkQdwN5dFJz6WDI
	7MNhygMSNZ4Fp0QfBZS6qNUei1UhCiBBsZ4VtiprDY5VR12PPtRCSqAakxySCqco5PnDeivrUw1
	Xwu2K6uqE4OF5iyffsOgKBou1oqPxJXrMvZjwJF9X866cJUbe5s77zi7/AFe9qFFJgrKY9nYYWI
	JSk+XZot2DXRGvdzVfHXLDrEBWyEXq3OwdazPPHmP1MnPf8zITUVr8YtsCL4fw==
X-Received: by 2002:a17:90b:268a:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3bbbb7c6913mr23615075a91.62.1798788217185;
        Thu, 31 Dec 2026 23:23:37 -0800 (PST)
Received: from ntust.ntust.edu.tw ([150.107.57.68])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm52187373a91.13.2026.12.31.23.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:23:36 -0800 (PST)
From: Kun-Yao Lin <alan.lin8901@gmail.com>
To: brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	shuah@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Cc: jack@suse.cz,
	leitao@debian.org,
	Kun-Yao Lin <alan.lin8901@gmail.com>
Subject: [PATCH 2/2] selftests/pipe: test concurrent multi-page O_DIRECT packet delivery
Date: Fri,  1 Jan 2027 15:23:28 +0800
Message-ID: <20270101072328.1230348-3-alan.lin8901@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101072328.1230348-1-alan.lin8901@gmail.com>
References: <20270101072328.1230348-1-alan.lin8901@gmail.com>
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

Add a concurrent multi-writer, multi-reader O_DIRECT test to pipe_test
where four writers issue 8-page writes and four readers request
PAGE_SIZE + 1 bytes while requiring exact PAGE_SIZE reads, verifying
packet boundaries and exact-once intact delivery across all readers.

Cap pipe capacity at 4 pages only when larger so constrained
environments can still run the test without growth permissions. Fail
immediately on reader errors so a writer blocked on a full pipe cannot
mask corruption behind a timeout.

An AI coding assistant helped draft and review this test.

Signed-off-by: Kun-Yao Lin <alan.lin8901@gmail.com>
---
 tools/testing/selftests/pipe/pipe_test.c | 186 +++++++++++++++++++++++
 1 file changed, 186 insertions(+)

diff --git a/tools/testing/selftests/pipe/pipe_test.c b/tools/testing/selftests/pipe/pipe_test.c
index 27f4bb8710..47dd65070a 100644
--- a/tools/testing/selftests/pipe/pipe_test.c
+++ b/tools/testing/selftests/pipe/pipe_test.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #define _GNU_SOURCE
+#include <err.h>
 #include <errno.h>
 #include <fcntl.h>
 #include <limits.h>
@@ -892,4 +893,189 @@ TEST_F(direct_pipe, packet_mode)
 	free(big_out);
 }
 
+#define CONC_WRITERS		4
+#define CONC_READERS		4
+#define DIRECT_MAGIC		0x44504950U
+#define MULTIPAGE_PAGES		8
+#define DIRECT_BATCHES		16
+#define DIRECT_PKTS		(DIRECT_BATCHES * MULTIPAGE_PAGES)
+
+struct direct_hdr {
+	uint32_t magic;
+	uint32_t writer_id;
+	uint32_t seq;
+};
+
+struct direct_worker {
+	pthread_t thread;
+	pthread_barrier_t *barrier;
+	int fd;
+	size_t page_size;
+	uint32_t id;
+	int err;
+	uint32_t count;
+	int *seen;
+};
+
+static void *direct_writer_fn(void *arg)
+{
+	struct direct_worker *w = arg;
+	size_t ps = w->page_size;
+	size_t batch_len = MULTIPAGE_PAGES * ps;
+	size_t payload_len = ps - sizeof(struct direct_hdr);
+	unsigned char *buf;
+	uint32_t b, p;
+
+	buf = malloc(batch_len);
+	if (!buf) {
+		w->err = ENOMEM;
+		pthread_barrier_wait(w->barrier);
+		return NULL;
+	}
+
+	pthread_barrier_wait(w->barrier);
+
+	for (b = 0; b < DIRECT_BATCHES; b++) {
+		ssize_t n;
+
+		for (p = 0; p < MULTIPAGE_PAGES; p++) {
+			unsigned char *slot = buf + p * ps;
+			unsigned char *payload = slot + sizeof(struct direct_hdr);
+			uint32_t seq = b * MULTIPAGE_PAGES + p;
+			struct direct_hdr hdr;
+
+			fill_pattern(payload, payload_len,
+				     (w->id * DIRECT_PKTS + seq) * ps);
+			hdr.magic = DIRECT_MAGIC;
+			hdr.writer_id = w->id;
+			hdr.seq = seq;
+			memcpy(slot, &hdr, sizeof(hdr));
+		}
+
+		/* A single write spans more pages than the pipe can hold. */
+		n = write(w->fd, buf, batch_len);
+		if (n != (ssize_t)batch_len) {
+			w->err = n < 0 ? errno : EIO;
+			free(buf);
+			return NULL;
+		}
+	}
+
+	free(buf);
+	return NULL;
+}
+
+static void *direct_reader_fn(void *arg)
+{
+	struct direct_worker *r = arg;
+	size_t ps = r->page_size;
+	size_t payload_len = ps - sizeof(struct direct_hdr);
+	unsigned char *buf, *expected;
+
+	/* Ask for an extra byte so a read spanning two packets is visible. */
+	buf = malloc(ps + 1);
+	expected = malloc(payload_len);
+	if (!buf || !expected)
+		err(KSFT_FAIL, "malloc");
+
+	pthread_barrier_wait(r->barrier);
+
+	for (;;) {
+		struct direct_hdr hdr;
+		unsigned char *payload = buf + sizeof(hdr);
+		ssize_t n = read(r->fd, buf, ps + 1);
+
+		if (n == 0)
+			break;
+		if (n < 0)
+			err(KSFT_FAIL, "packet read");
+		if (n != (ssize_t)ps)
+			errx(KSFT_FAIL, "Expected %zu-byte packet, got %zd", ps, n);
+
+		memcpy(&hdr, buf, sizeof(hdr));
+		if (hdr.magic != DIRECT_MAGIC ||
+		    hdr.writer_id >= CONC_WRITERS ||
+		    hdr.seq >= DIRECT_PKTS)
+			errx(KSFT_FAIL, "Bad packet header on reader %u", r->id);
+
+		fill_pattern(expected, payload_len,
+			     (hdr.writer_id * DIRECT_PKTS + hdr.seq) * ps);
+		if (memcmp(payload, expected, payload_len))
+			errx(KSFT_FAIL, "Corrupt packet %u from writer %u",
+			     hdr.seq, hdr.writer_id);
+
+		__atomic_fetch_add(&r->seen[hdr.writer_id * DIRECT_PKTS +
+					    hdr.seq], 1, __ATOMIC_RELAXED);
+		r->count++;
+	}
+
+	free(buf);
+	free(expected);
+	return NULL;
+}
+
+/*
+ * Check that concurrent readers receive each packet exactly once across
+ * multi-page O_DIRECT writes. Readers may consume packets in any order.
+ */
+TEST_F_TIMEOUT(direct_pipe, concurrent_multi_rw, WAKE_TIMEOUT)
+{
+	struct direct_worker writers[CONC_WRITERS] = {};
+	struct direct_worker readers[CONC_READERS] = {};
+	pthread_barrier_t barrier;
+	uint32_t total = 0;
+	int limit = (int)(4 * self->page_size);
+	int *seen, cap, i;
+
+	cap = fcntl(self->wr, F_GETPIPE_SZ);
+	ASSERT_GT(cap, 0);
+	if (cap > limit)
+		ASSERT_EQ(fcntl(self->wr, F_SETPIPE_SZ, limit), limit);
+
+	seen = calloc(CONC_WRITERS * DIRECT_PKTS, sizeof(*seen));
+	ASSERT_NE(seen, NULL);
+
+	ASSERT_EQ(pthread_barrier_init(&barrier, NULL,
+				       CONC_WRITERS + CONC_READERS), 0);
+
+	for (i = 0; i < CONC_READERS; i++) {
+		readers[i].fd = self->rd;
+		readers[i].page_size = self->page_size;
+		readers[i].id = (uint32_t)i;
+		readers[i].barrier = &barrier;
+		readers[i].seen = seen;
+		ASSERT_EQ(pthread_create(&readers[i].thread, NULL,
+					 direct_reader_fn, &readers[i]), 0);
+	}
+
+	for (i = 0; i < CONC_WRITERS; i++) {
+		writers[i].fd = self->wr;
+		writers[i].page_size = self->page_size;
+		writers[i].id = (uint32_t)i;
+		writers[i].barrier = &barrier;
+		ASSERT_EQ(pthread_create(&writers[i].thread, NULL,
+					 direct_writer_fn, &writers[i]), 0);
+	}
+
+	for (i = 0; i < CONC_WRITERS; i++) {
+		ASSERT_EQ(pthread_join(writers[i].thread, NULL), 0);
+		ASSERT_EQ(writers[i].err, 0);
+	}
+
+	ASSERT_EQ(close(self->wr), 0);
+	self->wr = -1;
+
+	for (i = 0; i < CONC_READERS; i++) {
+		ASSERT_EQ(pthread_join(readers[i].thread, NULL), 0);
+		total += readers[i].count;
+	}
+
+	ASSERT_EQ(pthread_barrier_destroy(&barrier), 0);
+	ASSERT_EQ(total, (uint32_t)(CONC_WRITERS * DIRECT_PKTS));
+	for (i = 0; i < CONC_WRITERS * DIRECT_PKTS; i++)
+		ASSERT_EQ(seen[i], 1);
+
+	free(seen);
+}
+
 TEST_HARNESS_MAIN
-- 
2.43.0

