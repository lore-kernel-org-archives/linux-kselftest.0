Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345614;
	b=0Xflb+CV9tYMs9/Z97A+6abqD3IUpMxX7Rg1DYT1lhEC6GbmQWCogLnqD7uHevxk1YQT
	 yteR0+5UyQr3WE1VptEkzy6WWfGRVeyIeh6dQaSgueHFJ04C38iKFcQ48ozT9jChLkeVP
	 Zo5ZW1N5mnHUxirdrCAsOZ2t64Q9uE/wvKuqBk+jkMbCX0gvUz9g56OaWp+6vy17c5Cch
	 VP9pWUeZV5MbBa85HLBSv1aOhu7cgW4MxHA/mXK64YxxPi3Vu4+wcfvpt5KyjpZZEeP7K
	 xHIygIVgr+rUqA5kU8vYlgXZf0TyCo/p/r67LBuzhBrCeNzYKCG4VCpSDoYW81Uk5JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3MQlfhuw6zLcKmV/twgqgYUGZ7kBZHLR6xO0tu9gSlU=;
	b=fA42eBRkxiyPMesg7ZqxfGelq5Pe2cFY3D27SoQrFI3D4Bq3bWKum0BxqUd/f2o//ToL
	 bnzwMbcQeR1kAKHnMXoPSC0O8zumUNylREkvJwGtLsrs3QO65/RyyQmCVhEJiivD3OC7H
	 biBZ89SNuuqMPZmXBD6luWizNWL8NR+WnOdckO8K7RBXsGzf4hUenny6030kmOv10jB4l
	 vTncYz5W63uvebLoWSBXyX0EDgJZ4LrNAqGqMgT66rBMwlAIdl/ONV/LqJVOPCuaLT0YO
	 a44Wv9lHZR6i484E9fd6WwtWHbDQlPBv1BEAHUYNwIp/LlDCCMVaI5U4UAE190gLxlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=LFEp9xE+;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06529606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 14:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06529606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=LFEp9xE+
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55995a9ca3so109802066b.1
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 06:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1797345612; x=1797950412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3MQlfhuw6zLcKmV/twgqgYUGZ7kBZHLR6xO0tu9gSlU=;
        b=LFEp9xE+/sSfoT3OAPVVgD3D1SJz2xW+OwXsCahEebyis5rnLOem98JRBMwXqZuIO6
         BTg0kS8FuS93oiBceLSlTTUHni5+4Op1V1mX/Sy0H6YdCZ4+e5oW1m0nTBP8ydQNm7Et
         k+NmlXrLSMeNQp627Yayn1RtoWxa+kQjchT+f6jIvOlNZ5aWdFb97a/h9t6tSAd32Jio
         Trz+h32T+7Z8eHz7u/qTa/54vdjpt8mxxmfzNz9KctdMfjdm6w3VLhkJsr3ZIf4BgrNI
         wQ0c25fNllnmkjPG0+nTLqcwuznj4r1gSIp/BrbOINpMySRS4YIzUiS6QNgNSWlUci4P
         uzUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345612; x=1797950412;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3MQlfhuw6zLcKmV/twgqgYUGZ7kBZHLR6xO0tu9gSlU=;
        b=kBOyiW1ubizN7621PWdFqPd0q8jMspkdW6Rj11sULATLYMX9t4mOzijdGbk1PRCbJj
         qSpksIUP88HwJYRKulTm0LIt2ePa9Tj8Bpd2uJDJXkpjNV1DGR0pR8i9wOLFxvc3hrpD
         tBtNXKvhcRE0X5XZo++zC1qs2MknXBYtXi86uuE89LsuLk0gBKPZahzVes0ezbe9HnHY
         VsoYJFPeqZ87mRrvgPrEwKYXkmufRpPGMXGCsWJGDGzprpxWzTjuSgOstjA2ecRFcDHV
         IVHlkUyqMX6I9cGy6ASqE8vOsP5t0NnyX1gQrREbd4YeHqI+Tt9uQF2xu8v8A8N056hs
         F14Q==
X-Forwarded-Encrypted: i=1; AL+hErHLPL7uk/DLtIMly7taCYONBpCn31HSmAHZYr+ErGtn+k8L/fNNFQqe7ikHarhhyycCmjfhNYPatk8UwZivrpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVilgAM9cGsew0aX9nQnQf3bdq27EnRPX0CbctICLsTskem1zK
	Q8W+wzOnF8J9d1e+I3TN1qZX5ZCj27qX+EqKRyCCOVYcP8kDdsmVhRPPbhgGIIK/rjc=
X-Gm-Gg: AZFdTZfJVKWjIBP3bOnQpk7KdzetEdp5Psoo9nnARovd2oOiIsN1RizcHlE2T+ItRnP
	AgRPFSZ+ipD7mGf4RMtD+PGO8sWVbXLzez8LdcojejO6pN7Zil+nWSPHqynCzt59zVMeIfQgCzY
	M0BcKk5s8ISJbDZbGewqCeSDci4fbNsJi8KDFd/cfU0c2gpYLOC9LOSBc/T8vofD615QNHm9z/V
	t0eNazPljmnvcN1shBNAsBjaVs9O9wewTAAVprJgMDtamPwsO0q4IshEEN7r/Hnt69LucQ2RTqa
	AEkTcWG4ax9Sc8HkebSBFgjm2eLFmmcXw3xRR9zZtKpO2dBH887BvBLfOIhVi9LSPGY/OV1nL+S
	0/Lr26P5Tl7n8w04WbAfIX2Z5JrRgo+n2I1abv+4KglAQ4puQZHfAzDqRkev/8FWaRfaS5emMaO
	6tlIaOmj1YYUg6lsk1F2dUsVf6OD66+RJIuk+HahfKus1XXb1x1k738AK28QJSwpmQx10c1faQt
	hNSmTMP+aISrfa4sD4rHVj/qB76/rEPtVOaP78Jiji3fSHjIMzWMo+ebjP95TnFjuLUvPZP705C
	9FHCF1KOv24VhFdlsVXEt2mS+Cc6p7AOTb+zaZ8tw5JL5QH2DObIr1nMONX+UFOE1Xpa
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c55f3971ba4mr743158166b.27.1797345612100;
        Tue, 15 Dec 2026 06:40:12 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:c])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d53a0sm66668066b.81.2026.12.15.06.40.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 06:40:11 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	davem@davemloft.net,
	horms@kernel.org,
	dkeogh@amazon.com,
	hawk@kernel.org,
	daniel@iogearbox.net,
	dwmw2@infradead.org,
	dtatulea@nvidia.com,
	noren@nvidia.com,
	alasdair@mcwilliam.dev,
	willemdebruijn.kernel@gmail.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	magnus.karlsson@intel.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ast@kernel.org,
	john.fastabend@gmail.com,
	donald.hunter@gmail.com,
	andrew+netdev@lunn.ch,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	shuah@kernel.org,
	rdunlap@infradead.org,
	leitao@debian.org,
	ast@fiberby.net,
	danieller@nvidia.com,
	kuniyu@google.com,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	stephen@networkplumber.org,
	gustavoars@kernel.org,
	one-d-wide@protonmail.com,
	ameryhung@gmail.com,
	andrii@kernel.org,
	aroulin@nvidia.com,
	anilkaushikwireless@gmail.com,
	demosthenes.ra@gmail.com,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	hangbin.liu@linux.dev,
	ihor.solodrai@linux.dev,
	jiayuan.chen@linux.dev,
	jolsa@kernel.org,
	joe@dama.to,
	memxor@gmail.com,
	lirongqing@baidu.com,
	louis.scalbert@6wind.com,
	mkl@pengutronix.de,
	martin.lau@linux.dev,
	mkarsten@uwaterloo.ca,
	mattbobrowski@google.com,
	michael.bommarito@gmail.com,
	razor@blackwall.org,
	runyu.xiao@seu.edu.cn,
	song@kernel.org,
	linux@leemhuis.info,
	wang.zhan@smartx.com,
	yonghong.song@linux.dev,
	n0ps1edzz@gmail.com,
	bigeasy@linutronix.de,
	jlayton@kernel.org,
	tianyi.gao@linux.dev,
	leon.hwang@linux.dev,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net-next v4 00/13] net: extra TX headroom for local egress
Date: Tue, 15 Dec 2026 14:39:50 +0000
Message-ID: <20261215143950.32849-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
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
Content-Transfer-Encoding: 8bit

Thanks Leon and Sashiko.

As the net-next commits this series depends on will be in bpf-next
after the merge window, I will post v5 to bpf-next then.

Please let me know if there is any concern around it.

Here is the plan for v5.

Leon, 06/13 [1]:

- A tag on a subprog other than the main one is silently ignored.
  v5 rejects it at load time.
- Reject the tag on programs other than TCX and XDP.
  v5 accepts the tag only on SCHED_CLS programs with expected attach
  type BPF_TCX_EGRESS, that is, programs in SEC("tcx/egress").

netdev Sashiko [2]:

- 02/13: "Locally generated packets" is too broad.
  v5 lists in netdevices.rst locally generated packets that do not get
  tx_extra_headroom, such as TCP, ARP, IGMP, MLD and NDISC packets.
- 03/13: Native XDP gets the headroom but still copies the packet.
  The commit message already says this. A veth follow-up will remove
  the copy, but until it is merged, v5 sets xdp_headroom for generic
  XDP only.
- 03/13: netdevices.rst says 256, but the field stores 64.
  v5 removes the value from netdevices.rst. The kernel-doc gives the
  units.
- 04/13: -z and -t together can never work.
  v5 rejects -z with -t in main(), and the usage text says that -t
  uses copy mode.
- 04/13: parse_frame() accepts "1g" and "-1".
  v5 checks each character with isxdigit() before the conversion.
- 06/13: The units of the three tx_extra_headroom fields are unclear.
  v5 gives the unit in a comment on each field and in the commit
  message. The field in bpf_prog_aux is in bytes, because tcx adds up
  the tags of all egress programs and rounds only the sum. The field in
  tcx_entry is in units of 4 bytes, because tcx subtracts it from the
  field in net_device. The net_device field is a u8 in units of 4
  bytes, so that it fits in a hole in the net_device_read_tx cacheline
  group.
- 09/13: No test uses a tcx link.
  v5 adds a test to tc_links in test_progs. It attaches, updates and
  detaches a tcx link of a tagged program.

Will not change:

- 02/13: The commit message understates the cost.
  The cost exists only when someone sets tx_extra_headroom. It is 0 by
  default, so nothing changes unless a tcx program or the veth
  attribute asks for headroom. 512 bytes is the limit, not the common
  case.
- 07/13: The macro takes only a decimal literal.
  The macro stays as it is, on purpose. Accepting macro names later
  does not break programs that use a literal. Accepting them now and
  dropping them later would break programs that use a name. A sizeof()
  expression fails either way. v5 says next to the macro and in
  netdevices.rst that the argument must be a plain decimal literal, not
  a macro name, a suffix such as 64U or an expression.
- 04/13: mmap() of XDP_PGOFF_TX_RING fails with a 32-bit off_t.
  glibc 2.26 and later divide the offset by (uint32_t) MMAP2_PAGE_UNIT
  (glibc commit 158d5fa0e190). This converts the 32-bit off_t to
  unsigned, so 0x80000000 reaches the kernel as page offset 0x80000.
  musl always has a 64-bit off_t. selftests/net/lib/xsk/xsk.c maps the
  TX ring the same way. xskxceiver and the xdp_metadata test of
  test_progs use that code.

sashiko-bot [3]:

- 05/13: Running the test with -h or -l mounts bpffs.
  v5 mounts it only when a test loads the programs.
- 06/13: The tag accepts a trailing newline, such as "64\n".
  v5 accepts only decimal digits, so a program with such a tag fails
  to load.

Will not change:

- 04/13: The same mmap() offset with a 32-bit off_t.
  Dup
- 05/13: The test should skip without bpftool.
  bpftool is a dependency of the BPF tests in selftests/net. The
  bpftool() helper in net/lib/py fails instead of skipping, and this
  test follows it.

[1] https://lore.kernel.org/all/11f6177f-7442-47cc-b59b-41d2ecd643f2@linux.dev/
[2] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796916434.git.tianyi%40cloudflare.com
[3] https://sashiko.dev/#/patchset/cover.1796916434.git.tianyi@cloudflare.com

pw-bot: cr
