Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708195;
	b=d5QulGHEJsyGVEZyThYynRDXyNdqE2n0ESIkXykYK0h0U3A1234n7zq9FvX6CXPJyuYQ
	 DJhp9rNdI1n+s9chHBaASiL8NRR/M52GNkS2UUvDFo6mdtDlcsiK2VjMW/47CpsMGiHVB
	 9Z2jbnuMOshhrkEsYwkzIF94TKUyF+DrVx+s46kbKPUO4xqErSvGh+gvlkRrGm2aXnwNV
	 LuvgR/Oig+eHPeHZFb3lDGn/lm9ahRDkjIT+Bq42k5VP9St/tnZ0U9NFPk/ck8cH1f3oR
	 cMwYKLEoaFWppLEqX8aLtpotV2mcEuZMNL0yqzEKNbYR9PidVEO7eUnaqYW/nr72G+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KFRc1Ebip7fAYtFg1xJxGitlBujB7GPKjYKLkjpdAxI=;
	b=sg0xyQBWs47GjwaX3NBVTd98zGXOLyIxKFwurcGYHdHmCfheA67PcnuBTvMRt+03DMr/
	 WaBoXww65fEMRG8efd/23yl41M92kkiHbvzktrg+CoE3YEyOo7nJU67Opjsz5UjYlaU4G
	 q20+RgHeZInL8S5NcTJJNl+Wi4pcNBjjkX/88fCrHX8LCebJr4UuOW+DSOtst2vchmcjN
	 /8k6rnCvpLWjK5CF3bLFQCpvua0oxjXwQJFSvxy/FjqjxsxGLh+OcjCmQjXcI3iLMAuzM
	 9Z4JyWyxT2dZTfdHvkHsZ5tsPiPTZfmgfB52MfP0RqjU6l9AV+pBcyjjLi3L+Xu2KRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iphYj9Op;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE7A606A332
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 19:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDE7A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iphYj9Op
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1422231a12.2
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 11:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708194; x=1798312994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFRc1Ebip7fAYtFg1xJxGitlBujB7GPKjYKLkjpdAxI=;
        b=iphYj9OpDHI7IZVviMhNPQAJExu4MThRRUmq1mvpwvr+9XlXWSFpLaR1GSs30UJ5md
         s9KifwaZLIvO/0m+etuHCG63ik20UaiwGgWoURVIyY3HYseANujBKUzoTj/e3DH7FaDq
         TJFxGI1H9UNIyqVzQw2rLWxF4oLUeyxuFXwGm0br7OTIbhkAsp25ARELnvcW2LeDQ+BU
         +cSksUgZfUz+yYOL4eZx7Ddyje/CYkwE3KshcDf/5ojyBw1ikyk9bHpreW/S/dy9CpMf
         SfHfpLFU63ZrvMJU/W79ScQhBBSaKP8XEs0blCNxWY2FNOafVyMF1Q94r1/q49BlQri2
         URog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708194; x=1798312994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KFRc1Ebip7fAYtFg1xJxGitlBujB7GPKjYKLkjpdAxI=;
        b=lIkVLtsJjL6bLp0TP3YwMe6Mh1x7HG6J/H5tu2LV30WA2fA3/U4iBB6Aonfnwl2W03
         Pob2CQOVODEVPVt7IVMDiliRkRykE0W50B/b6+RsC5VvBCVv37i7nvfDncptVmqaGaH8
         RAJuRXmqEQ+OSLjeOI26KsVCVWB8A5hNdXgwFoIAwWC8XNsYjCyrmhppYkrV+f2YDQMF
         QmpsbKoK3eYFc59sOy0YUrIdFvBLmUqQEd+xAxtYDi1yPSyrgOvTKy5HzgSnJ1mUZ8Ja
         mu3r0oh7CfjahcYwiWQrtee1vHR6xEHssfCK9YJvC3C/IziQh6vPlUh9Ep2LStsJzhBr
         qGsA==
X-Forwarded-Encrypted: i=1; AL+hErHCLNNQCd0wVAZgO+xN/H1qki1U+anCqG7D/66960vaA2qBgWYg++kcL0GUXjvT2byRinBFY46KUcJ2wunLlW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIOEas757H3x/BrEmryTIc/bgU130jmR4uKXm5A4FvzV5osDD+
	B3U+ItuFQpGdNKvWj0itkSyPOtpW1/WRHtUOQoJInID8kUdKSb1nywjh
X-Gm-Gg: AZFdTZcysA9mk7AyqlpPNoP6Dm1wwIptODXL6I6oP1yfBLUt4lehtnCTBSZOw7ZKMLc
	hhQF8HpYn81cL6mRCiJTwiX8GXa4Nt4D6hNAEQWf/8cx7y/uEwGIIv39Y+6k45r2/vpyj824jU1
	G15pu+Kxe3/wbWahCxYO/w5NKVUFeA2FgWKcY/iaWSjIqp0C0I8AZTDs3lB7NEX4oDuOS67DtW5
	itZUHfLeZH4DU/kPqOD48hLk222OEr2drBl6cVLzfqA777giiyRtg2J63QpZFp26dxue1OEmQhq
	oY0cSZIeiG2xAqU2f7Giyvk+pkC8lw2Fpnd71lZ60yNMnDKRCH3vSggoId0P0oDAeWnRLg5aJT5
	BtaC/V2oYzjKtIhM3CgN3xgIoXw/VeNJ/fYZYpIEATj3eRt4pTQYxedj+NLTm1Ew4SY/imVKrqY
	seOaMKlS61wbBTnH/8P/WtePXQt72CC96nIcjTpeuJZcAyjrrjJhtMiMbEaObcTebk4CaLSxfEm
	d7GqTBxma57gMhmsrTOjhtW43One8Bf6eL6QsM2T7HvMMa8KWgGNVSufaiUUOGsBXJ04enLIrkP
	7o+gPBp5lqKgkIaSkJQyS+XhWT9WeczOCn7ghpGX6ITJ3CO2AE+EwfoUqfNWm+sN5/EeQUyIegO
	71I3k5X3n9YTZVkeeLBjQY6ApuYZDNBzAAkT1sUngWehIMu1NVw==
X-Received: by 2002:a05:6a21:820d:b0:423:50c:73ff with SMTP id adf61e73a8af0-42cb777c8b7mr2587575637.42.1797708194209;
        Sat, 19 Dec 2026 11:23:14 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a24bsm1986332a12.5.2026.12.19.11.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:23:13 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Swapnil Sapkal <swapnil.sapkal@amd.com>
Cc: tony.luck@intel.com,
	reinette.chatre@intel.com,
	babu.moger@amd.com,
	fenghua.yu@intel.com,
	shuah@kernel.org,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	peternewman@google.com,
	eranian@google.com,
	tan.shaopeng@fujitsu.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	x86@kernel.org
Subject: Re: [PATCH v6 0/5] selftests/resctrl: Add MBM and MBA test support for AMD
Date: Sun, 20 Dec 2026 04:22:53 +0900
Message-Id: <20261219192253.930449-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201083426.26730-1-swapnil.sapkal@amd.com>
References: <20261201083426.26730-1-swapnil.sapkal@amd.com>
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

Hi Swapnil,

I ran this series on an AMD system without UMC PMUs to see what the
tests report there.

Machine: AMD Ryzen 5 PRO 4650U (Zen 2, family 17h), running a 6.8
distro kernel. /proc/cpuinfo has mba, cqm_mbm_total and cqm_mbm_local
but no perfmon_v2. The selftests were built from kselftest/next with
and without v6 applied.

Without the series:

  ok 1 # SKIP Hardware does not support MBM
  ok 2 # SKIP Hardware does not support MBA

With the series:

  # Starting MBM test ...
  # Mounting resctrl to "/sys/fs/resctrl"
  # Writing benchmark parameters to resctrl FS
  # Unable to find memory controller counters
  # Try loading amd_uncore module
  not ok 1 MBM: test
  # Starting MBA test ...
  # Mounting resctrl to "/sys/fs/resctrl"
  # Writing benchmark parameters to resctrl FS
  # Unable to find memory controller counters
  # Try loading amd_uncore module
  not ok 2 MBA: test
  # Totals: pass:0 fail:2 xfail:0 xpass:0 skip:0 error:0

Loading amd_uncore does not change this. After "modprobe amd_uncore"
amd_df and amd_l3 show up under /sys/bus/event_source/devices but no
amd_umc_* PMU does, and both tests still fail with the same output.
amd_uncore_umc_ctx_scan() returns early when pmu_version < 2, so I
think no UMC PMU can be registered on parts without PerfMonV2 and the
hint cannot help there.

In the v5 discussion Babu mentioned that the test is not expected to
run on older systems without UMC support. With v6 those systems go from
SKIP to FAIL. Would it make sense to report SKIP when the vendor is AMD
and no amd_umc_* PMU exists, for example from the feature_check
callbacks? I can test a respin on this machine.

I used an AI assistant (Claude) to help analyse the series and draft
this report. I ran the tests myself and checked the results.

Thanks,
Hyeonjun Hong
