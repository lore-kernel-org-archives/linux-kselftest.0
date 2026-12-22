Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973786;
	b=G0KNebVo6gJ9EuQpvwTk35xnGEINAhemyDcyVE0E/qKY3/QKKH1nKD3BeA+5su6iUkLO
	 cmU4W3eVVkVjJ/QovN2kmu12kGEmUZfzI6falT74CHDTCi3N6qOq/cF1ThwQo8dQdTZ28
	 EVHeF3i3YBA3AJX+WpRvnr8Ijv9vQJ/xSHmSOzle1XWARLxAEb6IT6Lk+TVaYOQWBJr0R
	 M7rKxngianOf3LxMtSeLWzU9l7VpZ3e2Ji29iG/X397QvHiWfAKEz2vDhpS6TkXlvZhAC
	 0SApLxXoSrHkDPMSHASC+WWozzdn1ohRHmNPZ+Z4Lo3GxPROmTpfMviyrZ/WW6CAH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973786;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+Mr6vYucG0FKAnlqw7qGuXVLq7np7Hz+sQa/mF09UiA=;
	b=OhvF/iFnJfRX/rjJy/7D8NXm9KrH/ol/FVWzXbDw9X+Dldy9sMkfMLV0RT/guEu2hVEd
	 EqBU7Wca/ZL3hGQih5jquxBiChv28PBX+j6sQ7L+AoAH61gxSL6yfI4766TEr1w47xcqp
	 oYFhkXbQf3n/YOfF7Ar29ONC756rdppU5lcYS3tvrzhhBp0DpjOi69PGqnq9EgHqpSYaY
	 Dw2eZndNve794JKzFI/bMW54a1+G2uRgU/FS4pqOb8CLPP2ILhQ7ZoOLTopVEpl5rolmJ
	 gvB0J16wM7Y2ncBZY/l70UpLNN33vWTam0Vm9+n1etba5ci6Ftmytx9vAbcNQnKdsNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Ot8E1VNS;
	arc=none smtp.remote-ip=79.135.106.120
Received: from mail-106120.protonmail.ch (mail-106120.protonmail.ch [79.135.106.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54747606A338
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 21:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54747606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=Ot8E1VNS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797973781; x=1798232981;
	bh=+Mr6vYucG0FKAnlqw7qGuXVLq7np7Hz+sQa/mF09UiA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Ot8E1VNSTTTpXSC95cm6quk7Ljl/U7Xrb8xO4bMK9KYTUTC8YGIQk3yh/W7SbCw4/
	 uDEN9PcKCHgvxyMBewYZhNfy2jQQs1T26gZJaQaodeR/M3LgbdMfMLNShl4iDRuUR7
	 E3MDhd4kSguV2UPBtlagzInlHjo3SHkhPUmd4sT+L3V7DZtv1+9NpLmT+61AINkmiO
	 wXn5cbxMmjuJ824sKjE0cU1nwhbTw5ABhQnHSDDzKesGnWl8nPyzCIBvOyixwT1gle
	 vrxuDM4ZZOQcsVk0rRt1KxpFIa17gts+qKYFdPXKGP5p2+tsScX5rN86Ki62KyMyLU
	 Ee3cSXlm3FHsg==
Date: Tue, 22 Dec 2026 21:09:37 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [PATCH bpf-next v2 2/2] selftests/bpf: Test xlated dumps of signed probe loads
Message-ID: <20261222210905.43708-3-vldsampaio@pm.me>
In-Reply-To: <20261222210905.43708-1-vldsampaio@pm.me>
References: <20261222210905.43708-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: 46003cf6c3cc920f64be95c50a532aa804da1c76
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

Check that translated instruction dumps show BPF_MEMSX instead of the
internal BPF_PROBE_MEMSX and BPF_PROBE_MEM32SX modes.

Add __xlated checks to the arena signed load test and a new test for
regular signed probe loads. Both cover 8-bit, 16-bit and 32-bit loads.

Co-developed-by: Yazhou Tang <tangyazhou518@outlook.com>
Signed-off-by: Yazhou Tang <tangyazhou518@outlook.com>
Co-developed-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Shenghao Yuan <shenghaoyuan0928@163.com>
Signed-off-by: Vinicius Sampaio <vldsampaio@pm.me>
---
 .../selftests/bpf/progs/verifier_ldsx.c       | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_ldsx.c b/tools/test=
ing/selftests/bpf/progs/verifier_ldsx.c
index acf4f0471e4c..e398a8076dc5 100644
--- a/tools/testing/selftests/bpf/progs/verifier_ldsx.c
+++ b/tools/testing/selftests/bpf/progs/verifier_ldsx.c
@@ -1,8 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
=20
+#include <stdbool.h>
 #include <linux/bpf.h>
 #include <bpf/bpf_helpers.h>
 #include "bpf_misc.h"
+#include "bpf_kfuncs.h"
 #include <bpf_arena_common.h>
=20
 #if (defined(__TARGET_ARCH_arm64) || defined(__TARGET_ARCH_x86) || \
@@ -266,6 +268,12 @@ struct {
 SEC("syscall")
 __description("Arena LDSX Disasm")
 __success
+__xlated(": r8 =3D *(s32 *)(r0 +16)")
+__xlated(": r8 =3D *(s16 *)(r0 +24)")
+__xlated(": r8 =3D *(s8 *)(r0 +32)")
+__xlated(": r9 =3D *(s32 *)(r1 +16)")
+__xlated(": r9 =3D *(s16 *)(r1 +24)")
+__xlated(": r9 =3D *(s8 *)(r1 +32)")
 __arch_x86_64
 __jited("movslq=090x10(%rax,%r12), %r14")
 __jited("movswq=090x18(%rax,%r12), %r14")
@@ -453,9 +461,40 @@ __naked void arena_ldsx_s32(void *ctx)
 =09);
 }
=20
+SEC("socket")
+__description("Signed probe loads disasm")
+__success
+__arch_x86_64
+__arch_arm64
+__arch_riscv64
+__arch_s390x
+__arch_loongarch
+__xlated(": r1 =3D *(s32 *)(r0 +0)")
+__xlated(": r2 =3D *(s16 *)(r0 +0)")
+__xlated(": r3 =3D *(s8 *)(r0 +0)")
+__naked void probe_memsx(void)
+{
+=09asm volatile (
+=09"r1 =3D 0;"
+=09"r2 =3D 0;"
+=09"call %[bpf_rdonly_cast];"
+=09"r1 =3D *(s32 *)(r0 + 0);"
+=09"r2 =3D *(s16 *)(r0 + 0);"
+=09"r3 =3D *(s8 *)(r0 + 0);"
+=09"r0 =3D r1;"
+=09"r0 +=3D r2;"
+=09"r0 +=3D r3;"
+=09"exit;"
+=09:
+=09: __imm(bpf_rdonly_cast)
+=09: __clobber_all
+=09);
+}
+
 /* to retain debug info for BTF generation */
 void kfunc_root(void)
 {
+=09bpf_rdonly_cast(0, 0);
 =09bpf_arena_alloc_pages(0, 0, 0, 0, 0);
 }
=20
--=20
2.56.1


