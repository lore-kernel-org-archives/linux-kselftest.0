Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064719;
	b=DONu9fanNxfvH9GmSfrpClnw+hk5Ykw11VPkOe+d+F6UfTnMaQdEHAKYAAAC1vMxF3Bw
	 ZHks5bRIaw/jLftzrw5etg4CJOg3++ZsyyshfWWOKt1X2meASyO0GUGMURb8khRuUEQWD
	 fe4xBxPcpL6mS/Dt9ejJ5lk2GrvWf1RHKeLvuggjlh5WZZWT+zMrSthtBEfG2DwrE0LoD
	 pUHHHlzS3oLod9pLMn/wVtygyV4cxGP1g8xQ8fnUbDJu0mrQKbvlcibE0Ur+alDPsi0xF
	 wcyXZ8Iyyx1zRuqCUAyTIFxvJ4Ph1dXbnyn9hZl0cB+Bz9cAQefAqzbFgz14QAkX0RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064719;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Assisted-by:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=Q1D20xra9a+iwQDH9G7OCPOhMKWduykXKwJXuuW2ihE=;
	b=iUul1HP9WMU5XOt+nB2nT8+Swrgj5RjwowJav+BNkurvpLKB0aaXcleB44fZwV4NTa8V
	 tLnZx3HWGfdOG3vLjsDWVTdcp/PhCFR16w7/3Nza1B6ifFUIdy/X/ci7dKhjSvX3AVXn1
	 7RKLWmmFIB+xs1sy+iOONvBS7IrgEPvYXabZPSrobrZj3sf7BUpLYMLHN29Smhc2E7hgP
	 mV319lf/Vmv5xv4ahASaDaojssnPfrlLnxaQPTPu1QEII9LkvJVuJ8o4bNi1z1tNy0ry/
	 ufctvXqxWCEHBzZta3LooI46QoHaQBDbp1UFZ9blads5y2BB3oCVDAMtI1XD+s24wkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=GDIhBl4l;
	arc=none smtp.remote-ip=104.207.68.21
Received: from out-93wp-a21.jellyfish.systems (out-93wp-a21.jellyfish.systems [104.207.68.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB01606A325
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 08:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB01606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=GDIhBl4l
Received: from fedora (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmfwY0Ftnz2x9B;
	Sat, 12 Dec 2026 08:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797064706;
	bh=Q1D20xra9a+iwQDH9G7OCPOhMKWduykXKwJXuuW2ihE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GDIhBl4lfOLit/31u5hxMtMZchZRXVsrr1qTpZ+CJMD+n+DybnaZvfDwywDyu2cco
	 l6XttOcTRr4Wdu+pMaeYlhJ3j53ipXAJuDxtQWXLZ1k61kdfiUudicN/riMCJLy+C5
	 QX73LYuDIaqrN88T5gF64sPhgAH/Hx1GiVdpf1RCAygiIkSZRIKVZ+bxDB6DG+Psom
	 N+JTg/ZtPVdik4duFl0PfiZtwW0yJ9tuKNBpupNgKHYzRWcrjCD3XJtVFC1SU3l2Pd
	 DBsLnYmHCg844ViYEHcZdTS0YWrEWOYFTnMV/kNTJCBf5pXOuuK9fFD+FxM+xOTM5F
	 ur5KfklwmhgJQ==
From: Tianyi Chen <hi@tychen.cc>
To: bpf@vger.kernel.org
Cc: Tianyi Chen <hi@tychen.cc>,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	yatsenko@meta.com
Subject: [PATCH bpf v3 1/2] bpf: Report lost RHASH batch traversal keys as EAGAIN
Date: Sat, 12 Dec 2026 17:38:05 +0900
Message-ID: <12bc6f4d5bd7886483e005c5629a47fc19c15878.1797064657.git.hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797064657.git.hi@tychen.cc>
References: <cover.1797064657.git.hi@tychen.cc>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Assisted-by: LLM
Content-Transfer-Encoding: 8bit
X-Envelope-From: hi@tychen.cc

If a key is deleted after a batch copies it, rhashtable_next_key()
returns ERR_PTR(-ENOENT). The batch code treats the missing next cursor
as end-of-iteration and returns -ENOENT with a partial batch, so callers
can silently stop before reading keys that are still present.

Translate a lost traversal key to -EAGAIN, as for a missing input cursor,
and preserve other iterator errors. Still copy the collected entries and
update the count, including for lookup-and-delete batches.

An LLM assisted with patch preparation and testing.

Fixes: 818e00848227 ("bpf: Implement iteration ops for resizable hashtab")
Link: https://github.com/kernel-patches/bpf/pull/14700#issuecomment-6641291019
Acked-by: Mykyta Yatsenko <yatsenko@meta.com>
Signed-off-by: Tianyi Chen <hi@tychen.cc>
---
 kernel/bpf/hashtab.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 6e2115477cb9..346a2afb4ad3 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -3556,14 +3556,15 @@ static int __rhtab_map_lookup_and_delete_batch(struct bpf_map *map,
 
 	rcu_read_unlock();
 
-	if (total == 0) {
+	if (IS_ERR(elem)) {
+		ret = PTR_ERR(elem);
+		if (ret == -ENOENT)
+			ret = -EAGAIN;
+	} else if (!has_next_cursor) {
 		ret = -ENOENT;
-		goto free;
 	}
-
-	/* No more elements after this batch. */
-	if (!has_next_cursor)
-		ret = -ENOENT;
+	if (!total)
+		goto free;
 
 	if (copy_to_user(ukeys, keys, (size_t)total * key_size) ||
 	    copy_to_user(uvalues, values, (size_t)total * value_size) ||
-- 
2.56.1

