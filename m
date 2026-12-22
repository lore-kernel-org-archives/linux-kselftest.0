Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957052;
	b=ebcUNMq5wFI12iMsXrdhy+VtE9a3zzvVAeDo8VEDE1FF/Z/KtEdApct/Fe8BN6Di55Ri
	 mBsUq1PmlBqOa8AAe3NkKGyJLTfdudLNEFwIr1JQI6YAcaR/ldu6LWXbiBhAGYngE+ere
	 LI6vwcGppp28o/3CL8X5eR1IuKvnFj9tOkbWo47JbgKdtq1WorUbTKnxx0FOIwFwZ99Xn
	 LRNMbWDKocJwoRrbjsrNX/iJBUEeviXoXN8WkNOLYLkRKjyxnct+hdtudyXhAXIkPwf47
	 iyb5JFD9zVHd1wxiiQxVWbE4vPYZASmigaMxyjXwTwT5E7ky201Okm8txjRn+A0k09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=988jDt9U9cceV09vcnuedQxvjhyo08sr90L1lu4I8Ek=;
	b=AqsqlvlVRqNvss+Fx5Nw4qGJnXJP54InQmbU9Fy0V/QVZsPT+iptlBvRH+E7X540Z/Cn
	 cSGs2P9IlOr6ua+i6uOpqILY9VobmlAxwV9bTgeJybuEKnT/7K1sqAWiBxwp3ohNdXcTh
	 Jn6oYE0cjpONUtqpGdTld2QCEtp6g2FPAaxOgnCoCucc05JCKI8v2kM66e1zbToHjiBrY
	 KJ+g3APecwk12VMCOxke2f28GZnQY1ETfErUnP0jn42bcOclr1swssFH1N9qC9jYp7Bbm
	 Ny2+lOCIzbxSyoABjywZFec/BOESKOdH0yradAB6juDu6bRLvsCO99PcjDLOIJHQTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAkD9kIP;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F9C606A681
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 16:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F9C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAkD9kIP
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso9694445e9.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 08:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957049; x=1798561849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=988jDt9U9cceV09vcnuedQxvjhyo08sr90L1lu4I8Ek=;
        b=TAkD9kIPQIYLbTNxL+KuhWDWUSm2/fhAovj+Mag3LxcYTnYeY7UTz1btgtAIO6zT8O
         BoE4cOifCw5Q1XyS02mmT1MCbP6q0hwUk9KkMbPLC28NdjhLB2+JIuUJDwCDFseZlmj0
         kamo8ZdJ2mOF+wfwEdVnZhSzQmrF48dYeVBMp7H2W4p32CgVXldQNB1kQ5Phy+8dXv5u
         F8f00hB+y48Ts0xmCuJUK64ShUQLGJJL4ru0Rh6NWx2XKytVckLNxA0HFi3PSyb/OUex
         LXgPw5ldZYKie1C7cQwFpUHcjTp7suOrRjje4Kis+fh15ZVrdwT9YC3+CV/O3qkx4NgF
         hUhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957049; x=1798561849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=988jDt9U9cceV09vcnuedQxvjhyo08sr90L1lu4I8Ek=;
        b=rUxJOKGBuPcEpIOamKkLILecCF9HetJtQrGZV2eHaISAmTn4BwrzsHPV/UCg4pZdYo
         uCRCp/7gak5ONylQd58BnqIzT8r6ausQcxYZUiGvL9mNo4rvocRortDn/bRTa3mXI1b/
         6Yvb7QURUDTdZDNgBv4oy/O1Q017itDjvarBV1v7E0yvvYFtDRtx919sdAcJR6J2runE
         gCRj6usu+E3Z4yB9Q5FgeRonXVq9+Vl3T9upCOTMdsrXLDcq6+NpMQNMU/v2/zHl6MFS
         ob2Yx4IUksRqRnrskgjRFTXgwfMS0PvSArxytFWd89st2shz0JPhpDcTt3G+jj+Uim4X
         PcTw==
X-Forwarded-Encrypted: i=1; AL+hErGPOIYmsewMMhO3R4qBd3pHf5p8kvWlixSd43S6/eX5KDKClIe9H7t9A9FRdjZbwtvmRrSSajdWALbpJ/gPxl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7w9UP4Ub4swFgZw0Ip7kcFC4GBVvclzaxpxYwrxHWsDj7ITtR
	viA9tCwRtQVrGwwvo7Ghj/OmkL+iDDNdLPPXIm0JsMzrb088aAzIkmvV
X-Gm-Gg: AZFdTZeX4na5tVp6WNVQd7QD1nRMeu791o/eTR1MtkatPZD1W7AYfAR0KAejVdPi7Ji
	5mh27AJhmx+9rvLBrvKZmFtdyKbUv6UmeEAgiFQwQXo2stMcbGUET5EnMD0wKFjYqFv7I/cjw1p
	qAQyJjRzP4OgsXlDpTbB8tVgAt7juQEKicVgL7DTD3oX9xme/PcJ5ZLrPr4on7k3TlamfzEQONL
	cg5XtJSw8WbRi9aSom32yD9Oyz7Tv+UPnNqWAajr1354foNTEvP7EPj75DxL8TXu2BMVCvAAhcx
	8L+TH+P20bLtQValj1j1IDznI0qASfgMPUBjGmGatCtaXmJNeqA6CpnoZXugHkUSFoPBjjMMmQS
	HwSQ3rrqzrHSCMEOoyY+5pyk3VfLfLNdmANsRzvQ/JvDgegj0re+JDUVIOGcNWE8CiQg6mwg+iF
	jGPl9pcF7RHAB9rHekEOlooy4mV1nsoGyE7RbUnT5Q0YW3Uf3+XJSq7RbgmmliAmUx7SSfqv3AL
	AS5bZ6a/rDEAk2qGP2KLAAtjwQ8REwoMs0qvDadbOeyXElEMz7C1mF00+HtKFYngR0VwtpiGuJ0
	5VfjI+tfRjU/TAdgFcMTYcdQJ7jhohHr91TdCEYJcLMxjKu3oOz4x76/ha/c/uQ+sXhkC1uJGuk
	B8WPy2j/qAYMdtHA57TRJa7xVNBm0asYJ
X-Received: by 2002:a05:600c:4688:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdcf8b94ecmr52149015e9.5.1797957049369;
        Tue, 22 Dec 2026 08:30:49 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm134541585e9.13.2026.12.22.08.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:30:48 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: "Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/mm: cow: check malloc() return values and fix memory leaks
Date: Tue, 22 Dec 2026 17:30:41 +0100
Message-ID: <20261222163041.67416-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Check for NULL return values from malloc() in child_memcmp_fn(),

child_vmsplice_memcmp_fn(), do_test_vmsplice_in_parent(), and

test_cow(), and free allocated buffers on all exit paths.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/mm/cow.c | 64 ++++++++++++++++++++++++++------
 1 file changed, 52 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/mm/cow.c b/tools/testing/selftests/mm/cow.c
index 3264a82857..2c0df7f625 100644
--- a/tools/testing/selftests/mm/cow.c
+++ b/tools/testing/selftests/mm/cow.c
@@ -120,7 +120,10 @@ static int child_memcmp_fn(char *mem, size_t size,
 {
 	char *old = malloc(size);
 	char buf;
+	int ret;
 
+	if (!old)
+		return -ENOMEM;
 	/* Backup the original content. */
 	memcpy(old, mem, size);
 
@@ -130,7 +133,9 @@ static int child_memcmp_fn(char *mem, size_t size,
 		;
 
 	/* See if we still read the old values. */
-	return memcmp(old, mem, size);
+	ret = memcmp(old, mem, size);
+	free(old);
+	return ret;
 }
 
 static int child_vmsplice_memcmp_fn(char *mem, size_t size,
@@ -144,26 +149,39 @@ static int child_vmsplice_memcmp_fn(char *mem, size_t size,
 	char *old, *new;
 	int fds[2];
 	char buf;
+	int ret;
 
 	old = malloc(size);
 	new = malloc(size);
+	if (!old || !new) {
+		ret = -ENOMEM;
+		goto out_free;
+	}
 
 	/* Backup the original content. */
 	memcpy(old, mem, size);
 
-	if (pipe(fds) < 0)
-		return -errno;
+	if (pipe(fds) < 0) {
+		ret = -errno;
+		goto out_free;
+	}
 
 	/* Trigger a read-only pin. */
 	transferred = vmsplice(fds[1], &iov, 1, 0);
-	if (transferred < 0)
-		return -errno;
-	if (transferred == 0)
-		return -EINVAL;
+	if (transferred < 0) {
+		ret = -errno;
+		goto out_close;
+	}
+	if (transferred == 0) {
+		ret = -EINVAL;
+		goto out_close;
+	}
 
 	/* Unmap it from our page tables. */
-	if (munmap(mem, size) < 0)
-		return -errno;
+	if (munmap(mem, size) < 0) {
+		ret = -errno;
+		goto out_close;
+	}
 
 	/* Wait until the parent modified it. */
 	write(comm_pipes->child_ready[1], "0", 1);
@@ -173,13 +191,23 @@ static int child_vmsplice_memcmp_fn(char *mem, size_t size,
 	/* See if we still read the old values via the pipe. */
 	for (total = 0; total < transferred; total += cur) {
 		cur = read(fds[0], new + total, transferred - total);
-		if (cur < 0)
-			return -errno;
+		if (cur < 0) {
+			ret = -errno;
+			goto out_close;
+		}
 	}
 
-	return memcmp(old, new, transferred);
+	ret = memcmp(old, new, transferred);
+out_close:
+	close(fds[0]);
+	close(fds[1]);
+out_free:
+	free(old);
+	free(new);
+	return ret;
 }
 
+
 typedef int (*child_fn)(char *mem, size_t size, struct comm_pipes *comm_pipes);
 
 static void do_test_cow_in_parent(char *mem, size_t size, bool do_mprotect,
@@ -298,6 +326,12 @@ static void do_test_vmsplice_in_parent(char *mem, size_t size,
 	old = malloc(size);
 	new = malloc(size);
 
+	if (!old || !new) {
+		ksft_perror("malloc() failed");
+		log_test_result(KSFT_FAIL);
+		goto free;
+	}
+
 	memcpy(old, mem, size);
 
 	ret = setup_comm_pipes(&comm_pipes);
@@ -1512,6 +1546,12 @@ static void test_cow(char *mem, const char *smem, size_t size)
 {
 	char *old = malloc(size);
 
+	if (!old) {
+		ksft_perror("malloc() failed");
+		log_test_result(KSFT_FAIL);
+		return;
+	}
+
 	/* Backup the original content. */
 	memcpy(old, smem, size);
 
-- 
2.53.0

