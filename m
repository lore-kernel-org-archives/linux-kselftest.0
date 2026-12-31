Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732913;
	b=ablOKjb4q1HWIPyY5YDlqfGfinDiGB70NKZzF/gsTjchkwe4UNSbAGu/Nx8WCpoxuTUD
	 ZzRfhNSpS7Il67YRYBu+KA1nK2JCcL8W4q9cbitKD3/upyoPjwWiiHg1U8avurf1FY4J5
	 DgebagVy6qpC44YwukDEfkT/mbjurmiXuNLMsLszXYMBwacBVjSjJ1Ky8PYYAY2rBPI50
	 q8PIHQw0I9e8dtK1T0dudF0ANLQ9LYXxJwS2culh+H2QpI3xpsl55dzvkI5WICyOHR082
	 b6hi/DEgAbeJMnbKoeObmhzFteln//mBLQOkR14Qc+fed/TtoUmFOthZHRdYv6+2QPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732913;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FVG/cKn9mdmztxlawep4Vfe4PvGNV7ypjX6WMElXx4Q=;
	b=weNlKGaxGES4IAVm3UREoIR55trB0zzt/On8YRVV37DkgnR+wG5c7xfy2jTGDX29w8qo
	 iFaxMRWnbHQn9F8ZGJGtScKlUn3qm9YRMPJhtIe6AgRNKpOpGtdSeUQFxxsAEpZpEyoZ2
	 LqePNL1QkAA/EDXVOt/JFBLf6PeHg2iaFtho7NvYjlEN+836cG3/Gpp2BDzVlhxmfuJT1
	 0gJqb1otXpG37/YNMCB/vN4o7tVW0wLlS8OIuSgXVMuGl6nN5kZ+N6DgWZyKj2Bc5ChL/
	 sJoyqm75RpnNwJ55mroOBhgxu0tK+LCq4OwBryjtR/aBtS9CoScYitbpl5pWJOwKFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=eepDsM14;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BE3606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 16:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BE3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=eepDsM14
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1798732910; x=1798992110;
	bh=FVG/cKn9mdmztxlawep4Vfe4PvGNV7ypjX6WMElXx4Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=eepDsM14fH5g6oSh1UQdaQwK3R1Ycd3OQdEjKYC9t78n5N7Yfv9DNV1W+w7BHYMuF
	 QcwKQK3KZ9TakqL4HIyI2VAtjajCsLOHgF1jX5oLm0FqMZydDuIFSz0UYkZYw0Hg1S
	 kSiGX3CXSrf6KzUroFpHg51JSEbf5IELCrf8jfh4Nz8lZQ9XWwt0FpyNmyASW2/bQa
	 xIS2j2SbssskZ0kfuj2MDCaxzhiPH1OkDc/C8f68M99IeFDbY1DaqtTSCnB6skC/7L
	 o2u8hczLCkiXlTS88JnBjSoGpL2hW8XbxmbIiKfyT49mMvSX4Y4TDiXXpKVsncGhdm
	 rfmWkpmq67jKQ==
Date: Thu, 31 Dec 2026 16:01:44 +0000
To: bpf@vger.kernel.org
From: Ananta Srikar Puranam <anantasrikar@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, shuah@kernel.org, linux-kselftest@vger.kernel.org, swarn.priya@wsu.edu, basavesh.shivakumar@wsu.edu, Ananta Srikar Puranam <anantasrikar@pm.me>
Subject: [PATCH bpf-next 1/2] libbpf: Keep the verifier log terminated after patching it
Message-ID: <20261231160020.264536-2-anantasrikar@pm.me>
In-Reply-To: <20261231160020.264536-1-anantasrikar@pm.me>
References: <20261231160020.264536-1-anantasrikar@pm.me>
Feedback-ID: 205594559:user:proton
X-Pm-Message-ID: 7075fced8917621d580873b2e41eaedbce4d328a
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

When a program fails to load because of a failed CO-RE relocation, a
missing map or a missing kfunc, libbpf replaces the bad instruction's
lines in the verifier log with a longer explanation. If the new log
does not fit in the caller's buffer, patch_log() cuts it off and drops
the terminating zero. A caller that then prints the log also prints
whatever comes after the buffer in memory.

For example, with a program whose map has autocreate disabled and a
400-byte log buffer followed by an unrelated string, the log printed
with %s ends with:

  BPF map 'counts' is referenced but wasn't created
  processed 17 insns (limit 0) ... peak_state<<UNRELATED HEAP DATA>>

This happens in normal builds, without sanitizers, whenever the new log
is cut off. patch_log() can cut either the end of the log or the
explanation itself, and both lose the zero. The log_fixup selftest did
not catch it because it passes part of a larger zeroed array, so there
is always a zero after the buffer.

Fix it by writing a zero at the end of the buffer whenever the log is
cut off, as the kernel does.

We found this bug with the differential fuzzer for linkers and loaders
that we built. Claude (an AI assistant) helped me reduce the case, write
this fix and the selftest change, and draft this message. I reviewed the
change and tested it with the bpf selftests and with the programs
above: before the fix the log is unterminated whenever it is cut off,
after it never is.

Fixes: 9fdc4273b8da ("libbpf: Fix up verifier log for unguarded failed CO-R=
E relos")
Signed-off-by: Ananta Srikar Puranam <anantasrikar@pm.me>
---
 tools/lib/bpf/libbpf.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 1efdd4bf1a..7d97b0509c 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -8957,6 +8957,7 @@ static void patch_log(char *buf, size_t buf_sz, size_=
t log_sz,
 =09/* size of the remaining log content to the right from the to-be-replac=
ed part */
 =09size_t rem_sz =3D (buf + log_sz) - (orig + orig_sz);
 =09size_t patch_sz =3D strlen(patch);
+=09bool truncated =3D false;
=20
 =09if (patch_sz !=3D orig_sz) {
 =09=09/* If patch line(s) are longer than original piece of verifier log,
@@ -8976,9 +8977,11 @@ static void patch_log(char *buf, size_t buf_sz, size=
_t log_sz,
 =09=09=09=09/* patch is big enough to cover remaining space completely */
 =09=09=09=09patch_sz -=3D (orig + patch_sz) - (buf + buf_sz) + 1;
 =09=09=09=09rem_sz =3D 0;
+=09=09=09=09truncated =3D true;
 =09=09=09} else if (patch_sz - orig_sz > buf_sz - log_sz) {
 =09=09=09=09/* patch causes part of remaining log to be truncated */
 =09=09=09=09rem_sz -=3D (patch_sz - orig_sz) - (buf_sz - log_sz);
+=09=09=09=09truncated =3D true;
 =09=09=09}
 =09=09}
 =09=09/* shift remaining log to the right by calculated amount */
@@ -8986,6 +8989,10 @@ static void patch_log(char *buf, size_t buf_sz, size=
_t log_sz,
 =09}
=20
 =09memcpy(orig, patch, patch_sz);
+
+=09/* truncation dropped the log's terminating zero, put it back */
+=09if (truncated)
+=09=09buf[buf_sz - 1] =3D '\0';
 }
=20
 static void fixup_log_failed_core_relo(struct bpf_program *prog,
--=20
2.98.0


