Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399175;
	b=ORjSIPoPmZzt4ZUx6vWjLM5XZ/U1TDv7OzZpY1dUY2jNlMjEGXFWdl8Xm/SvMnEVOx7p
	 rbbhaBlMzLScNT4ynNouc1fS0L4Zeq6eIcYYE3bSsTo/P2LYkzIDK3677xiBvrSHmcMCh
	 JnVFXF7w3S2W+8v1ejZEKTmHrw7KDI5UXBisZXDguTLUMIXXP4wh6amChXR3hRKAIpsky
	 saW+2AnT2LsTl8c4PTca3gpH5UPs4RGyUVHfbhh1n4HpxmpD3ZgFwnU+zw8AJPSgd8O3t
	 pyz9179nk6T+ENlshHD5+q8QFXEFwGXHzTtMZLSLgAzGeEoHoMDo3ZACNbtV3zdLlMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sU0Qp+ykD4ifMrx2Kb+z4ynCadulu/9QJcV155dq+k0=;
	b=ZjdTcC6nzSPC2gA5wmPnWFW5ZviP8q60/sOcEDKv4VeNuFpwlDO6YCBpS8aIldU8twyJ
	 lzmAE3P/DI12xQFao7Ksk/3GmNgiKymwaycvYonj2Ks1ZmqqrhRV3svszkeku16VSzYiT
	 z5PwwWtBHe35LkfYhSJyp8mh889cNhRepyRhTGImIi6iElLYCrecTF3rxQyoJdfNh63na
	 0FaFKjRfprvVQn3xLfxdcuTnE9F2thnJXlE3dOrFInONxO2RdqJRbhfOqUY5jnlWKvpmQ
	 hR9d1FtMg/LvkLhzqmS9a/lv69PD+mdgz8ZoM0MLtYJ+IllJFPbn+ky8rSwguN2dalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jYUlaPCV;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E438E606A689
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 05:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E438E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jYUlaPCV
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd4a2so4090796c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 21:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399174; x=1798003974; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sU0Qp+ykD4ifMrx2Kb+z4ynCadulu/9QJcV155dq+k0=;
        b=jYUlaPCVz4yR40eTNh7+/VyiqAq0MWxqbFK7SBsQ+oPZF2BN6cObfcej2TT0XmEx3k
         zOxxB6KYKd9SiPkVa5+cjwJACfWWv+3U3Tc/RB8vaOPKS+eeSullHVPruBIg9SLYHBId
         TRb1AmNG/RINLdMquT6ib3aoRVGzic7a9HL6jO2kCJdqqp23mjgVDwFSLFJIjW4295Te
         +PfOtaKnIUTr4SEdaLJzct4SPZ8icfLXGO/NHIki2+JQQutq6qR8oEZH0U7bx9zMwY53
         oRVMzsoAJjU2B25zofvx8viKr+ZycAXAO6ZCgbc0apKHsP1+CS1mzpQhdwGG0PKOnQhx
         IOTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399174; x=1798003974;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sU0Qp+ykD4ifMrx2Kb+z4ynCadulu/9QJcV155dq+k0=;
        b=p5W20p2bmrz6OVLm+bKv/hfofZe9KIIOsyC+g8U+JmEn4xQlG490CtAbBE9/ZZJNFy
         UqoZn3d5UDpbXks7Z3UdgKe5WmPBDuD5nVB+FypSBnwRn2/AJgEBkFRn/qcA+CD2BE56
         SZjkblLC1QgoRYQtYnBYKwByyuGpZ5Hx7U/6cC5r3m/hRodneSh59hy+e1oWcSewgCxO
         7IeATgRivCst8XOwF79ZTKn2oUJqTk+DKnPvpBv6cg30KlyL9Nz8YFhzh6SbezqgVeIj
         xNaIIr/pljOG+hAuOzm0LiH4QeSmhP8aJXgzHWJrcciqSaE5JbShdlJR078cAXmy7BTw
         AjXA==
X-Forwarded-Encrypted: i=1; AL+hErG2Nz0DSBkX8m2gy8rpoxLU1Afgl/TE+ntzWst9q0BW455rQEa1uFr1fobVweSAR4deDp7XaZK/hfwjEZNaHMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDiL5khCjfFU+pgCD2cE72DdU88c+wW1ACGiCsPSPtndCEQBI8
	nksm8zHkTMtqsHxVDCdx2gM9r71gQeF9cO19Qt7IPR9Byy2fexatAZYnvlE1LPFfXFXRKSJM7lb
	j0ZFBdASbpw==
X-Received: from dyblf38.prod.google.com ([2002:a05:7301:a26:b0:38a:5ab5:64ed])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2d96:b0:389:ef33:6483
 with SMTP id 5a478bee46e88-38a546e49ffmr2218867eec.26.1797399173593; Tue, 15
 Dec 2026 21:32:53 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:21 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-10-irogers@google.com>
Subject: [RFC PATCH v5 09/16] scripts/sbom: Treat objcopy -g and --strip-debug
 as flags
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

_parse_objcopy_command() lists the value-less objcopy options so the
tokenizer does not consume the following positional argument as their
value. -g (--strip-debug) is missing, so for

  objcopy -g vdso.so.dbg vdso.so

vdso.so.dbg is taken as the value of -g and vdso.so is reported as the
input. CmdFile.get_dependencies() then drops vdso.so as a self-cycle,
silently omitting vdso.so.dbg and the vDSO sources from the SBOM.

The same already happens for arch/arc/lib/Makefile, which strips
libgcc.a with --strip-debug.

Add -g and --strip-debug to the flag options and cover both spellings in
the savedcmd parser tests. The s390 vDSO strip rule switches from -S to
-g in a following patch so that function symbols are kept in vdso.so.

Fixes: a1a248adf1b0 ("scripts/sbom: add command parsers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../savedcmd_parser/command_parser_registry.py         |  5 ++++-
 scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py   | 10 ++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
index a48040b2c13c..82ca0f6d91f7 100644
--- a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
+++ b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
@@ -82,7 +82,10 @@ def _parse_compound_command(command: str) -> list[PathStr]:
 
 
 def _parse_objcopy_command(command: str) -> list[PathStr]:
-    command_parts = tokenize_single_command(command, flag_options=["-S", "-w"])
+    # Value-less options must be listed, otherwise the tokenizer consumes the
+    # following positional (the input file) as their value. -g/--strip-debug
+    # are used by e.g. the s390 vDSO strip rule.
+    command_parts = tokenize_single_command(command, flag_options=["-S", "-w", "-g", "--strip-debug"])
     positionals = [part.value for part in command_parts if isinstance(part, Positional)]
     # expect positionals to be ['objcopy', input_file] or ['objcopy', input_file, output_file]
     return [positionals[1]]
diff --git a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
index 93787a1cd156..1b0b4371209c 100644
--- a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
+++ b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
@@ -234,6 +234,16 @@ class TestSavedCmdParser(unittest.TestCase):
         expected = "vmlinux.unstripped"
         self._assert_parsing(cmd, expected)
 
+    def test_objcopy_strip_debug(self):
+        cmd = "objcopy -g arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
+    def test_objcopy_strip_debug_long(self):
+        cmd = "objcopy --strip-debug arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
     # strip command tests
     def test_strip(self):
         cmd = "strip --strip-debug -o drivers/firmware/efi/libstub/mem.stub.o drivers/firmware/efi/libstub/mem.o"
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

