Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363861;
	b=UkIXGW99bFrrXAKmYRhDz+wMKo8VqLKny7o4mMzHZuYwK/hqM/n9wWQFtIJH+jEzevqu
	 rryS0/JLwDEbL8mCnbm6bczbfMEXYhRpLKoHlO71+mpjsMWapmbnTDrDcHZCPTFdpSTgF
	 gcVATyQBjwPtPWwu9VPf9HLecjAEtIcxpkShyCMdBPnnP9q/GzNmwek3pbrdOmPWvnMJg
	 aH5olkVJ21+4NzuEjyEsBlGdiyIr/o1ACD9fOMJNL8ef2VbqUBjcGmo2dBQkarwEP1zeN
	 dAmBhM8lUIQJBmqcxMG0FWL1dltEC/Qx+bEoruT0dRc83lFXA27AG6CNxPKLgXPBE9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
	b=pl+Afme+IK6kk9gued6WoOn+Wpkav64fZItC3SCP2TIBTQ7w5oqya/QlKK09vSRUd6Gq
	 pOeDdxpT2km1KbStthvHBBuV5IPwBxNqmKq73ocYav6P08lz2Lm9xGMht9Znp3XRycdLL
	 03rZ0QeKklA8nU3mNtpwaKwm+VQ33uNRK+AtUp/bv7r+If1tSy1b/JfrdQB6/LXywVDr2
	 Ft1yvR+p9Wuxs9ZJXoDTOnQQWsb99ndf2zLxA608Ii7rAlifdynRGy2dnz1UaFr0CscgZ
	 bg4RJHkfRlc1PF/Qak4RC0J1d57B8fNDjmJi1KBOpyzBKkviqcIErP1EUZhj+dpYS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dSc9w0kt;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD8F606A326
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD8F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dSc9w0kt
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so782808f8f.3
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 11:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797363860; x=1797968660; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=dSc9w0ktzbPunTM6LXoicoc+AItVxd1YHTBhABkf+Zx9soDPYeadNQS0/7a9j4o7cX
         qwej7jj/Imiub00rm49gQ+QiQJTduXZavrGOTL90NUiG1t09t+8KTNAq7XzUpZPwzHcl
         YVkqDiMoOmP19bHSJWQvmTtqTu9xz9wGXW0xQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363860; x=1797968660;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tQ0HnBPPYjS2BnJ47Tfh65TaFYni/teGTAbC5AGuA/A=;
        b=Ngxp3EU2W6IQTKuJWLZDBWGmDEVd3GJImJ2v+M4Pbg1HIIoznDRYtMCIdj9WE5Zjty
         Tbmic1TijJTiymNKSI7ltH68FPB5u6pAwDpizyBkcjoBFgCQMy/POndxA5+aavGyfTt2
         2rSOM+ZKZDvzveLqsmtGF1G+kBd68IEmYCIkVWO0w0DC0bRKjOsEoClbi7LilxxDS39D
         ayzCgpnijnahynYNqCJ4Xsgm4HFGI7Va/uK6tNGihxtCqdg+uV35pb0s+sfG7Hcc6CQA
         HTvE6NrdtUvhW9XZiGoM7V3tKMkjTACakuqKcZifYonMRRy9/eNjTm3XwoHmDqVPUZxd
         jNOg==
X-Forwarded-Encrypted: i=1; AL+hErEMUZxiQCFfcV8KmDmzKLtg0ZbwSaLmklarRuHaSkKngwZWXiJ8E3YQpMyO68M05Ee/kb9FxvQdPcnyC4az8PA=@vger.kernel.org
X-Gm-Message-State: AB4q+uERwhAmSld4dMufMwtlNRNRcrQSyToe2Bl0C4XgsWVosELKwlHo
	MZ47NcGhRxXcTzthXZAxfAYcaBsxe/0cMOGZufIvSBfOo80qAnFkrM7Mlw/kehRO5SA=
X-Gm-Gg: AZFdTZcAruQrErI5Qbcml84Tr+QOd+znFMchHLe/8y6f8+TnlIcuu6xgjerlMf2HD8+
	ea36/ncL9r9JNRLAJ5Ryxmx0OpRTGq2ItoxIyU0pS+YraRGsgq2fXnx9DDWEm3QEdeUBE9AU8jt
	0pfET5/S9HNj08gp3cTk6W2lYtbnVVzEWf2WzGX3MlgS4foCOne2oPcjo+qYsNFoWfVJBqk4UV3
	W9o0b7+Nu23VJLd1GtYEZtsKYmiFILy3vga3AEuh2z9Q/uileg8zK8NNeCZ9HpDvNPHS9RdPOKZ
	vT09l3y9RH4zXSHCsv0W78zt6mSBSBPU6cq5e8ErQQ8d0M2OjHvZhVBR9dOswHcXsq7sLJlhkD0
	p5x74DuIBnOAvIdllIvgG8GJIzRhysxUzIIFe6PLWKL3VAEqoW8KYoJXv4Q6BIsU6/azA6qAajq
	CYb6RVhaLiosBPZioS7YX2B6Pb4oP/kFfh4op9AdkmepH7LRW86VpUFQGvkWztX3RcWZZsyPvvo
	i5FiqV10WGfNjFp1/OUsxKeE3oj6/kdXc5AV+y+t7veM+LUO04l+FHHO49BtqXTV+/zPCf63P/q
	x6hvoAsm8zZuCGquYocwDADe+9il+nLoeqmiaePVzqsjtP6KnPYDRJWSnVPXtH6VmtIwXfa/q7A
	GA8iSfpyHK6+ePhNF8iRPjKZRH86v6D4MP/VkTBqTCg4X8qYvDaFloiUyEAbEf2TQONZejX7czA
	oCJKFp8fbDceIJNbVuoH71YOBmg21r4ZPD+b6rerdr/WTksLA4v9GRbB8Do8vF+Gs+y2umLdRiv
	OOamTcDg+MomJKqp9ygoytmkYIOwSNK0iJIIAW/Z7s=
X-Received: by 2002:a05:600c:1c29:b0:4bd:906b:7e12 with SMTP id 5b1f17b1804b1-4bd936b1f01mr348675e9.21.1797363859959;
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9287041fsm9735505e9.1.2026.12.15.11.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:44:19 -0800 (PST)
Date: Tue, 15 Dec 2026 19:44:17 +0000
Message-ID: <cover.1797363782.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH net-next v3 0/4] netconsole: give the console of each target a
 unique name
To: Breno Leitao <leitao@debian.org>,
    Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Gustavo Luiz Duarte <gustavold@gmail.com>,
    Simon Horman <horms@kernel.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-kselftest@vger.kernel.org,
    netdev@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    pmladek@suse.com,
    john.ogness@linutronix.de,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

0d97bae9abbe ("netconsole: register one console per target") calls the
console of a target netcons_<target name>, but only 15 characters of
that fit and a target made through configfs always has index 0, so
targets whose names start with the same seven characters all register
a console with the same name and index. At the moment that only means
that /proc/consoles can't tell them apart, but with the per-console
loglevel series [0] applied on top, the second such target fails to get
its directory in /sys/class/console, and the replay trigger planned for
netconsole [1] would go by the same names.

Patch 1 leaves the target name out of the console name, as Gustavo
suggested. Every console is called netcons_ and takes its index from an
IDA which all targets share, so the consoles are netcons_0, netcons_1
and so on.

Patch 2 adds a read-only console_name attribute to each target, since
the console of a target can then no longer be guessed from the name of
the target, and patch 3 documents it.

Patch 4 adds a selftest which enables two targets and checks that
/proc/consoles lists the console of each of them once. Breno, this no
longer keeps the names you chose in 0d97bae9abbe, so please do tell me if
you'd rather keep the target name in them.

This is based on net-next, since 0d97bae9abbe isn't in mainline yet.

v3:

- Call every console netcons_ and take its index from an IDA shared by
  all targets, instead of looking for a free index for each console
  name (Gustavo)
- Add console_name to configfs and document it (Gustavo)
- Make the selftest find the console of each target through
  console_name
- Exit the selftest with EXIT_STATUS, since shellcheck warns about
  ksft_pass (Willem)

v2:

- Find the index in a single pass over the targets, and fail mkdir with
  -ENOSPC once a console name has no index left (Sashiko)
- Use Link: tags for the references in patch 1 (Andy)

v2: https://lore.kernel.org/r/cover.1796594604.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1796410817.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/84b8d91693e56f6026271bc40553bcb6657ab24d.1764272407.git.chris@chrisdown.name
[1]: https://lore.kernel.org/r/at84qygscue8crQi@gmail.com

Chris Down (4):
  netconsole: give the console of each target a unique name
  netconsole: show the console of a target in configfs
  docs: netconsole: document console_name
  selftests: netconsole: check that targets get distinct console names

 Documentation/networking/netconsole.rst       |  8 +++
 drivers/net/netconsole.c                      | 42 ++++++++++-----
 .../selftests/drivers/net/netconsole/Makefile |  1 +
 .../net/netconsole/netcons_console_name.sh    | 54 +++++++++++++++++++
 4 files changed, 92 insertions(+), 13 deletions(-)
 create mode 100755 tools/testing/selftests/drivers/net/netconsole/netcons_console_name.sh


base-commit: 078098e3d3c79b629bcc59bec0ee7f3f260b4d93
-- 
2.56.1

