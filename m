Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797267;
	b=RGvL3eyN5zSFqhuuiUfpVGyJUjeuI6olqdiPNtKSoHU5kL25mVmWnsfPEoeg5BkLUX0y
	 xDc/zYVzWpk77iwTS9jD2+hD86vlOeA6y6nFyoMGC08sLgRdwh5OY0piFX3TR+ruPC+Xo
	 dU2mMBe19K3lGh+JZNGUO3fBwSrBwipcnWlFkWYZLNauTpS8WSnqsHWW/iUoAf5Tp5IHn
	 +rON+KysLW2iMMn0QENXdjm4hUfXj66KKlpNqvXrKopszYUfFVWGTYeITAozArdvSd+9a
	 L+YlKYP0IpMuiBjE1WWx/HmdBMjHB/e2wpnYuwjGUn8n9fsmDB3hoQkTWCw6G6aR/qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uN6fjfCXs4nBgRggxnU5f80tJdhyfB6bBN4XDZqFu1U=;
	b=Tw0g7lo8yhb8muEpinw9TucVVedqZJFmRiF/07e8+/zjYyUkkg4MAGXJFe9BvSVZAIkD
	 drbLrkIRiEqbgfeZvuIOPgNVmzVDiyCh7rdS7SE3jMkhPmxH7EhBrwQns76arDgP9AWcJ
	 msCRY7ltoIWTFLxAyE9dSt8RXJZ2/VVTEp4Qf9gveWqR21c7xLvtrRwhTrYed870JORvN
	 cHWG/MiYo1t98RLl1LvhpAT3jX8UntiX668iwwuD+DiCJj90wedWFDnsoGWln4B7lbclx
	 QSy0TCiQBeYJKRM0FgE4eV7dtsMTMa6hPtTiKpmvM1xLbp/m4tianXMLTMOPdsLimtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEzoPmDH;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEF5606A683
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 09:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEF5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bEzoPmDH
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso6417994e0c.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 01:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797265; x=1799402065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uN6fjfCXs4nBgRggxnU5f80tJdhyfB6bBN4XDZqFu1U=;
        b=bEzoPmDHiu/PtYsiXG6gY3B9FdmIhi8i1egevLN48lIkJSJRPPJr9jaZTEEtmj7xSE
         kRhcwHIkiTIrhp22T5yxvh3XWabQ6yLCQjZ3l7TvtnNu39Uqv5c6ReOTZhtC4cOFPZ05
         FRyk4kipISkfZnMWG2AJgwonK/vbmi/wkooGysBLaw/bhDDfdesg00wrK75L0U/0P64p
         vTxbx4KeH/xP1Cvb661TnIe6g8G0qHzveB/MrCzsNZuMCbwVcBSe53sfNVLJlBR8GzZf
         Rwjrc1euuM5lwpRfX46vUjDSSSuueib+S1xuMC6IUBdl9R4Yv5xLRahZRPi7qQNY2F58
         4Law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797265; x=1799402065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uN6fjfCXs4nBgRggxnU5f80tJdhyfB6bBN4XDZqFu1U=;
        b=yyTNI6HYKuYFl6MaxwfDH64pu1JRXVwDciRvUMUZuLCbHyaKpN2cRigeZJoGHoq9jl
         2Y84mcCmBwQ5I6EGD7cXK9cfpzH3fRFbzI1o7q6EPPpM/sD8o965meIaU85N79JJxm2S
         oBQvoiJeK4MOlp5Vmftob8GL+HKTa2tdARTKQ+sryN56Qg/6nXZqBOOzroUaW/vaXdye
         s0zWNtsGPBAmQFH5G7ItVmq67kZpXti2tIlkzrcvXaCUi6lCX7osrMD9iSwxkEKmjIPO
         HLJEfD1RAKF0jYKD17v4mpvjzfSHujftuEZqD8/u++B5h3cGl3kcTGV9KD8eBepZPSLw
         P7og==
X-Forwarded-Encrypted: i=1; AL+hErHwtTCMpQVCxniWnRxDufavHA7FuzVwWh0ytGGo4WaYyhxJGqFuc8O2599jU71lipmUNVlAPOnQNX78slQVyl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/MRYMScD45lnytj6OdWYrnciipO5mr9jieEBXeeHuJ1Cqxbp+
	1qY0XxOnm269eF0Oj8QumN0Lxo0z33k1lOYN+opmcwPPcILLhBeqxcC3
X-Gm-Gg: AZFdTZcvt5vbOz7SPLOGRfEKu1vMEKKEx3NysTNeqApBEw/qnk31k1YH2MF0O99aOd9
	vXS3ii1kfR67cNWE0XTel9oYXGv0OqJGaXI8ZZ+UYmiTiqviEs/+Crf4rnkberkAOXFJOoCXAOw
	g3+cJafrcjc1MVjDhbQZKOvAX5m1sAdt9eyn0o4fnLfXlqc39UcJktATQ84WYd0RsRthHSf3xid
	0EYzkHDxZBIRdCYNya2g7FlgAWhBc/8YHJUVSVBo/4t1I5NRRwsYYvTQ66KmElfFui/uK/5Q1tW
	kcvoZfbbNaC62V6gV0Z2BX+ENpXGlXH+kPsiNgrE8jEwXMeXEm4cTeSsCW/3YTarg8YXbJv6Eba
	dLAAg1jGEZ6W2LASEqc8hMWX6rW0c37cQqjlGRJ1ek3aD/5TJRcqX2KAuuM2do0pX1XYlv5JPUk
	QiItLLVjpwPugem1XJDyvzcJH5xNi5IOy45tlFlDy8D/+Jl72sSX7SPKV0ht2U1nwAwV5CqHFBB
	41knbG3NE0jFQTU2kTgPc2LhUGcmDBLZ1yDZfhXk1tkIEJgBBp+XjffksIIDVFqULKeocucO34L
	94JPulZEIw46ce0VWiKnjNbCN4txOnZyUioYi9zE7vYBrnCmQKi1eB+OUkBWglvsITQTzPom1Qe
	AFJsF9Cs=
X-Received: by 2002:a05:6122:4f83:b0:5e9:5e79:aa5 with SMTP id 71dfb90a1353d-5f1f4bb1bb6mr6306564e0c.7.1798797265556;
        Fri, 01 Jan 2027 01:54:25 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:24 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v10 0/3] net: openvswitch: fix a feature leak on a failed change
Date: Fri,  1 Jan 2027 04:53:42 -0500
Message-ID: <cover.1798727565.git.houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series contains three functional fixes for OVS datapath feature state.
The complete selftest changes from v9 remain in a separate local validation
overlay and are not part of this public series.

Patch 1 uses one user_features value for the upcall hlen and padding decisions.
Patch 2 updates feature state only after fallible per-CPU PID work succeeds and
balances the TC skb extension reference on feature transitions and error paths.
Patch 3 annotates the remaining lockless user_features readers.

The local validation overlay was built with virtme-ng. Targeted runs of
runner_helpers, dp_features, and dp_features_recirc passed. The full OVS
selftest run did not complete; it timed out at psample. The test kernel
configuration did not enable CONFIG_NF_CONNTRACK_ZONES, so that separate
configuration-dependent path was not exercised.

An LLM coding assistant helped prepare the code and messages and ran the build
and targeted tests. The submitter must review the final patches and confirm the
DCO sign-off before sending.

Changes in v10 since v9:
- Drop the explanatory comment from patch 1, as requested by Jakub Kicinski.
- Remove Reported-by and Link from patch 2, as requested.
- Keep the full selftest patch in a local validation overlay, not this series.
- Rebase the three functional patches onto net/main 32e1a480465c.

OVS maintainers: please review these fixes and provide an Acked-by if they
look correct. No OVS maintainer Ack is recorded for this version yet.

Historical versions follow. These entries describe the earlier posted
series, not additional changes or test results in v10. In particular,
v9 contained four patches; v10 contains only the three functional fixes.

v9: https://lore.kernel.org/netdev/20261224065246.3615325-1-houminxi@gmail.com/
- Split the _ONCE() and locking-comment changes out of patch 2 into a
  separate patch 3/4 (Paolo Abeni). This added a fourth patch to v9;
  the series name and the other three subjects stayed unchanged.
- In patch 2, use plain loads under ovs_mutex and sort setter locals in
  reverse Christmas tree order. Use READ_ONCE() only on lockless
  readers.
- In test_dp_features_recirc(), test rejected 0xc sets with recirc clear
  and set instead of setting dispatch only with recirc set.
- Do not register datapath deletion when add-dp fails, and propagate
  cleanup-registration errors. Run SKIP cleanup for all sandboxes via
  ovs_cleanup_sandbox(), failing the test if cleanup fails, and drop the
  per-test manual ovs_exit_sig() calls on skip paths. Keep suite exit
  status as SKIP when only the helper test can run.
- Add the host-only runner_helpers test for the runner changes.
- Rebase on net main c7e9456f54e0.

v8: https://lore.kernel.org/netdev/20261216104013.2701388-1-houminxi@gmail.com/
- Shorten the comments and commit messages following Aaron Conole's
  review. Use ovs_fail() for test diagnostics and fold the feature
  lookup into the check.

v7: https://lore.kernel.org/netdev/20261127173039.ovs-features-v7-1-houminxi@gmail.com/
- Clarify the upcall and reference counting comments. Propagate the
  add-dp exit status in ovs_add_dp().

v6: https://lore.kernel.org/netdev/20261124145033.627044-1-houminxi@gmail.com/
- Split the upcall fix into a separate patch with its own Fixes tag.

v5: https://lore.kernel.org/netdev/20261118065435.2367014-1-houminxi@gmail.com/
- Use an empty per-cpu-pids attribute to test a rejected SET.

v4: https://lore.kernel.org/netdev/20261115163134.3202677-1-houminxi@gmail.com/
- Report test failures outside the sandbox log.

v3: https://lore.kernel.org/netdev/20261110174651.972936-1-houminxi@gmail.com/
- Use one setter for the feature bits and split out the recirc test.

v2: https://lore.kernel.org/netdev/20261108123424.2825403-1-houminxi@gmail.com/
- Skip the recirc check only on EOPNOTSUPP and update the test config.

v1: https://lore.kernel.org/netdev/20261107113403.797779-1-houminxi@gmail.com/
- Initial version: failed SET feature update fix and selftests.


Minxi Hou (3):
  net: openvswitch: read the datapath features once when sending an
    upcall
  net: openvswitch: do not record user features when the change fails
  net: openvswitch: annotate lockless user feature readers

 net/openvswitch/actions.c  |  2 +-
 net/openvswitch/datapath.c | 61 +++++++++++++++++++++++++++-----------
 net/openvswitch/datapath.h |  6 +++-
 net/openvswitch/vport.c    |  2 +-
 4 files changed, 50 insertions(+), 21 deletions(-)


base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
