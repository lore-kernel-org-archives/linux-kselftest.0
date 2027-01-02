Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798883479;
	b=qwFtyL72N0vcqlRselweTbBY8voY+6BMEYfoLsNn+zURivPRlrj2kfIYR0qKhEFw7RF7
	 u1NGMKju6m/pzcCLQqiDaSgVWqG+MLVgxlQg+1DgNg+op4BZ84ZdfwM+XCNRxIv+cloX9
	 D8HSOrIHl9JLKgBKnWrLECWI9/gIz4fJeRnUrEYBt3qSavgYJ/36Eg4q9zIgGTfadBePj
	 ZoDMVmaSNBquin/6GKYjUvDpMuZ+B2vS/q3dRYoYOkyXVG8/aB9uU4/Bi1Snw7a5Db9hO
	 y4xThjXwSe26s4RBJiGBaioxjQ+HKCg/e7P1pUlwxDE8COscCRXKhaMM3ERa6DHveyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883479;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F9at4LxiaH/G7lxI0rQr1ueuCLrUhO/wFPPvRIfea8g=;
	b=KjWPVxhDNG/ovVtp6EQKu8bn2vR8G2ksrRBzE2hh8aAs+IrfDHp4GhmZmNbbAk+tA7Ft
	 UqNq6uANW0KEDPz8VhpgwEDgaFLqOPSUZYcCEMoP8tS/gZBftiRgUed0dcd4AxlKEC2gX
	 1jtYUOllHSD18bikIcwB8ClYwk1g/oeZUF1qiUyQx8NBYAHhomEqI8ivayayPMiL0GUlI
	 Rj/7HgZuIYBvMIzl/d7ZWhDC6KJjqm58nGQnH/Swmv/1JrTmEqOlN/M2+2t3pFWuAp5Lv
	 AfJ6o8xnE7osk3bnhcPCfxAtRkjyzLdD/ZO1Unz4YwsB5X+d89g0gBRLcUoIc/n90YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rnr01SiC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33863606A31F
	for <linux-kselftest@vger.kernel.org>; Sat,  2 Jan 2027 09:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rnr01SiC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798883478;
	b=izpA1pRAEIFTCQJ95LIV5N1741x2xhogQmccRwCvBfCxa6ULJzdP0xqbxiX1Cc8fYcDZ
	 lBIMbWDkSqo7jUJ7XzDlvZNTwQLk67+MYQcsx6PhcZ4ewQNPV/ABbmh/BeUXVgtsBMefU
	 tHgyUcKXchkKJA51v/hkUWksEQJkIq4kLPqJJHC/R8gDENnvMyKmXh3OOCSKQsORaQ+qu
	 eiPMa1Ubd2zZna3gKgCPBCWUeD5n4l+MLAQIKOqjhk1mMdosa5Bue/S3MPC7PrYmYGwns
	 8DRyv06yHBsVNlo3DXVQDSNTu00sScv+zxfJO5IYJqqypfwYcZVDVtRiLKDyp2NFDEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798883478;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F9at4LxiaH/G7lxI0rQr1ueuCLrUhO/wFPPvRIfea8g=;
	b=xm21DycxV50kPRLpV1n2swrOEXwS57PL+kf0cFJ+beYTPtkne3sBwTzqQXdQKjJ2CtNi
	 Ihg2NfxSwQsZ3VDxDzKMkkebuK0whz3LvywhYclKXEkl58rlnOCYxDpa71nZtuKNbzE3d
	 8lAkKeJs1+3b0bqqrL4VVD6R6Sr0sRYOM4hERx9hYbQBqcPem1LtBQ9ZqnkiR6CliiU1Y
	 tJDNBRpYli6OZHHyB9OZQdQVyGfqkcgMTEE61V7YKeuaAYTLAr0QrKrxGYbcHtDk+C5rT
	 OK/zZdO+hkIQ0O7jCEbT4qHz2nrCztopQYtwBCm83IdaIHh8jJxAAFCBFefEaje2QwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CE061F000C4;
	Sat,  2 Jan 2027 09:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798883478;
	bh=F9at4LxiaH/G7lxI0rQr1ueuCLrUhO/wFPPvRIfea8g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Rnr01SiCG5y9eMhsvvVYkf/G762hd9T/DfWMVh0pNkWoqg5+z+HsCIs1iTAoQDeIA
	 cXd7susXsdfFgw4prasVgLQrZ6+Xtwnj6J1sVyAY2xdywLe6VxoXgWnzt/6V9exLuV
	 j4tZ7hW0ZV4nKm9p+sU6/JNrqPdExOfn7oDM4VbeIgm9JIhUaMJTrQWMRXdhH63OXP
	 tmVABJtXmAgJEp941LW+JXcrrs1sv8tLUlKvLWYkXkkaeqw5otN70jy4L/hYwUEB+z
	 7Sj/Ucupgll7d9zE0+/pRW8C/sFI3EB1Y1KXzzbHWUu7+bZzTDFBhRh1gnOTI9K4Sa
	 Zky9/ptPxCEkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B34F859515;
	Sat,  2 Jan 2027 09:51:17 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 04:51:14 -0500
Subject: [PATCH] selftests/mm: gup_longterm: fix VMA leak and mkstemp()
 error path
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
Message-Id: <20270102-cat5-gup-longterm-l1-v1-1-9a1a2eb96ea8@mailum.com>
X-B4-Tracking: v=1; b=H4sIAJLIOGsC/x3MTQqAIBBA4avErBvQAennKtEibbKBstCKILp70
 vJbvPdA4iicoC0eiHxJki1k6LIANw/BM8qYDaSoUloRuuEw6M8dly34g+OKi0ZNtTPGuMZagpz
 ukSe5/23Xv+8HcDVuemYAAAA=
X-Change-ID: 20270102-cat5-gup-longterm-l1-128c555c9bb2
To: David Hildenbrand <david@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798883477; l=1585;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=Vx8etHmLkZI4U/giyfxRoQpgzyAl3EFVgfL6kg9STh4=;
 b=nkGIotv1Wy3GRCCzImN+vxjEHEp5L6HnXvhC5TgNvp57jujfylbuFvxsMI7U3rmIIrPLAIsO3
 tQSWUeRpbGOCuvXCHvme3q0C5rfs2RrEexpNLG4Z5TNQJwPYWhfJU8g
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Break out of TEST_TYPE_IOURING instead of jumping straight to report
when skipping an unknown filesystem so mem gets unmapped, and skip
unlink() if mkstemp() fails to create the temporary file.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 tools/testing/selftests/mm/gup_longterm.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/gup_longterm.c b/tools/testing/selftests/mm/gup_longterm.c
index c9d8b44912638834e70cfaa0e4d46a4648701268..ec9e5e00c5382a9d9bcea1909f17db2fb13a13b1 100644
--- a/tools/testing/selftests/mm/gup_longterm.c
+++ b/tools/testing/selftests/mm/gup_longterm.c
@@ -235,7 +235,7 @@ static void do_test(int fd, size_t size, enum test_type type, bool shared)
 		if (shared && fs_is_unknown(fs_type)) {
 			ksft_print_msg("Unknown filesystem\n");
 			result = KSFT_SKIP;
-			goto report;
+			break;
 		}
 		should_work = !shared ||
 			      fs_supports_writable_longterm_pinning(fs_type);
@@ -348,10 +348,9 @@ static void run_with_local_tmpfile(test_fn fn, const char *desc)
 	log_test_start("%s ... with local tmpfile", desc);
 
 	fd = mkstemp(filename);
-	if (fd < 0)
+	if (fd < 0) {
 		ksft_print_msg("mkstemp() failed (%s)\n", strerror(errno));
-
-	if (unlink(filename)) {
+	} else if (unlink(filename)) {
 		ksft_print_msg("unlink() failed (%s)\n", strerror(errno));
 		close(fd);
 		fd = -1;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-cat5-gup-longterm-l1-128c555c9bb2

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


