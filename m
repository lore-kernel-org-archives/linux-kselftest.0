Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152611;
	b=LALf1pub7kKjTGm1jLZBtVKuX43TXh2c8RCUAyjeMkjDP/zdvjwquhEQ5+DN98K8Bhsi
	 FNAAwUV/OEySo0DedO/p0LEJ2OB4F5mnal1wYSLRZEfA1ftaJ4TtCGG9ijIaAnjGHNsfm
	 OAm0fXMJ6E1AscDt/atyZMxWaZXDN5+jOxBkxbjjoorFPUefkuwwRBK+UMAzYtZfcIgkY
	 WiYuOPskrVmJQQj6SXrqzy2FrmLNNPcFlwYp0GC5Atn2JAE0Te3+QbJ9cvbHb8i59FCYw
	 J4qa6+e81M5qYOPQRBD0IMhM+cud/Q+TqzCW0x7JLwjJSefbdCm7fcK5Ntb2qXP+fbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
	b=TYxYe3Dq3F66c1V2j8UOIao0hE4Bta+KFl/PLEaY/8XdhxSCZaZwvszCib69aUgc7zsw
	 11XBFyaeezGP2e+I9xwZYN7AafFf2ESXbrFPSYZcQwuq6Abw6PU/LFog+qfaSue1B8KcJ
	 ZznqiwU1VKW8O42y/rEuaqXByeG6seBz2pohdzMJae0mNInsABaABpBeL8zqdqps8djuU
	 LhMwxdNT/XA1TkQnkMpnRyCjYi+AvTA007orU/CoGq1WBcjOQUjDWXDchqOMao5A0QXIz
	 CLYCrR/z9VLArk3iPFVjQeWccTpjtcTx26vWlr8xFoiNsdGf+VYvQaBZpCazWDiSZFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n43/VmGg";
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184AF606A681
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 19:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 184AF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n43/VmGg
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4d86f5328so82841687b3.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 11:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152610; x=1796757410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
        b=n43/VmGg6DIf5vmtWjP+HdwORQemJRNYgnozUjqVGeIcI6+krnNqBCV7OsBMnGei/g
         i0mb9URzJbpv9ZE37Ema3nBPyu3lR6mYL1ZwwUnXSsRxW0+LROpaf4TQ1FnCmeM+UQHS
         KzOzrqlZaK0T+PbtVTvAC6nFV1IGNFJzhk9EjohCUVIGE9ahop84doRD+WVCUojHCblD
         /0hoI3SCZgL0+cNoyTMMMyNylebTsVfEH05LQuTJ8PpMpXwJpSiT/+mgKliDUrsxHoLb
         88sL+ClNuCyNt/BrbnmYXf9A9W+ya0A9eq3mK+kcbpu3fTj6ZTlnzpbzIesuzk3cFfZf
         mfyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152610; x=1796757410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1X3nQLkXTzdWP5UuBDA/xSxVUcVCzxVfdphW3AIMgis=;
        b=cDk/zS42Sx8H+MkZVlnOhEEmWKkQq1pyxbEJ2sineQG172OK4GmQVLqrcD53Vdrj4/
         OKwUVBuez7/yyXcF519XuhlxXCX4wZK8aX69Klt4JeIYl0Mz3GMvV6qJxIEt7mlFKEc2
         NN7XS8F1Hr4tyXsXoHoScd4Em160lMklhmn+9Dap37liCuamTMJr6RYnb7GWQVnogIja
         ac6HeFQe9BZ3VH44ojFjumMhT8WP9P2AmIzAtBpCwLwxvJ8FjZCZbdLCtfg5o2j0o84M
         qvcLppgcts0/cOLdjy/C2AsaxUrK30CODeDCCwyYi7QsFi5XlMVZXjWUUDSOmFRYhni9
         n0Tg==
X-Forwarded-Encrypted: i=1; AL+hErF2A8L7i5cU1BhZzXC/dskslDdH2zjRyWVXAVP6HVpyPzgq4JHln8TX8jrSuk8uyesBzYHfbg2QuD+P+eS9yak=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1oaAGK06DUTi69/IWt1yXqjfogNhDgEIUscLM+hqJHe1i/z2x
	kjaGfwKJKt6FZDhA7pzYW59J5hwNQVc8PreJaI0Drx3ZlwFKZGpPPqPw
X-Gm-Gg: AZFdTZf8AQ5Glfdbq1V6hIFXzE8tWNSBNER/xKgfS/Pbjfz9JM8N28pVeHRGC/IRBtp
	N+zA8m9m1TeziKElkgzTc0D8N97t2+WKoo1eEybqL7DceRyfNcMbOfLVDpSaZZB1a1kjIqYqz53
	Eq2avteB2DEVB8RJ/2iAcwd2j3UwDuNIZHkIJ5Cu0GLaMwG8AjuY565yg/NabT3eZcsPJrfnFPy
	+KkCESfQEcqDC3FCwjbfvd6CyJUiW9qxvoqRw94pPbcxYM53iq59jL+3D038aPvcAtrPAAIjaqS
	Lmlg0nOtGobcSkOejbVXUaPnbaCSwPt3pHNc7dBNpDPzOAq2Bixf28JTYK3iSzzdQ7GQSSIPAoV
	VE3MxdIWLvLMN1pSHL/WCshSAELRXH4N8Ap5rE41C0WOHCTR/fAtwsnnUPDLVU7VLSQkJ6l88sT
	PzuPIJLlPyCT1AQAyaExENVH42xtQQ86whma3n3mvSy6dYzWKRUGMVY4TUCqiUg9Tf9XubD2clH
	/syAlBexwYLRsrFXWTrig24u3FQn3vHDwy5IDkrjTfuDwB62h5ks1jYp0NRSwaUADq4bSSA+sGE
	4++f7Lj0UMWiXncQiITNjdjnuz/tsw9tiTnxYRl3t1P//zmUPsadfbznHn1b/jLsfuGTa/fAx5k
	boU5FCO70+ZEiWY2GnWQgyvAMGg==
X-Received: by 2002:a05:690e:479f:10b0:67d:c0d2:d1b1 with SMTP id 956f58d0204a3-67df4410894mr13133175d50.23.1796152609932;
        Tue, 01 Dec 2026 11:16:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a15b99sm330086676d6.38.2026.12.01.11.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:49 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v5 1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
Date: Tue,  1 Dec 2026 22:16:41 +0300
Message-ID: <20261201191644.44219-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201191644.44219-1-ndokutovich@gmail.com>
References: <20261201191644.44219-1-ndokutovich@gmail.com>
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

mkdirty and the ksm PROT_NONE test write through /proc/self/mem into a
mapping that is not writable.  With CONFIG_PROC_MEM_FORCE_PTRACE such a
write is only allowed for a caller that traces the target, so both tests
fail instead of skipping on a distribution kernel.

Add a helper that performs that write on a scratch mapping and caches the
result.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/vm_util.c | 29 ++++++++++++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h |  8 ++++++++
 2 files changed, 37 insertions(+)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..c933e6c575a4 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1119,3 +1119,32 @@ void shm_limits_prepare(unsigned long length)
 		shmall = val;
 	}
 }
+
+bool proc_mem_force_write_allowed(void)
+{
+	static int allowed = -1;
+	const size_t pagesize = getpagesize();
+	char data = 1;
+	char *mem;
+	int fd;
+
+	if (allowed >= 0)
+		return allowed;
+
+	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (mem == MAP_FAILED)
+		return false;
+
+	fd = open("/proc/self/mem", O_RDWR);
+	if (fd < 0) {
+		munmap(mem, pagesize);
+		return false;
+	}
+
+	allowed = lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) != (off_t)-1 &&
+		  write(fd, &data, 1) == 1;
+
+	close(fd);
+	munmap(mem, pagesize);
+	return allowed;
+}
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index b5d59729d432..52acf1a6b725 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -68,6 +68,14 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
 
 bool detect_huge_zeropage(void);
 
+/*
+ * Whether a write through /proc/self/mem into a mapping that is not writable
+ * is permitted.  Probed once and cached; the permission depends on the kernel
+ * configuration and on whether the caller traces the target, not on the
+ * mapping.
+ */
+bool proc_mem_force_write_allowed(void);
+
 /*
  * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
  * ENOENT on unlinked files. See
-- 
2.43.0

