Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861467;
	b=VvOvDWVElcV0iagJh0M8TnRrxsCIGzeRXsHb12ZxhKyRH7yqU44w11dANnNCgJ4ToTiN
	 IRSBU0cjTrBDmzgqvr9dYmAQclO3i5socPeYarl2CC7xORfJpqnw3uA7oivKli3UzNK5j
	 ya+IEww3FcrEzFJ/nWxTAAm5j/0k3GDNCd6ydtAsPJHKcBqINd5UdMx7naWxmmIzqrjRY
	 ej5p7OfNBSzeu7T5oWLeEuF+/a7kI5T4fDZO2Ebn25kxBWwCJJlvvSx6SnKIU+QPuI+l8
	 KsHublaAlxk2SC56aMp8V6I/lIa0nKQBUCcp4hhmjREXMWgJYa7B9ZLWaGaR6OATqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861467;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FFpB/W3qqLNQVtnFH7BKmqmBJGmgeTOji+frumau6To=;
	b=DPUlcd/rw8FAUM8Dr7RORtMBk0AzLLpc62C0XJ8hnvM3weYkESJKhItfQigorxN9Im3V
	 zq4F098blfb6lW3ysbinWg8HRC/k3Gq/XuzfXjq072PTO1i7Keo8fMMoxPuufitLkf5Mo
	 5m9I83zU+SwNziPShM2BotA+xN9Nx+7Tl6kAFjPsDA2pG9RgnoR6TKy/KhVjgjdxvbftl
	 xN61d41vgWFvBLPuCaAPhHXTZzxsznL3CpTShVgaFmUFHi+GJP6HCcxOM4qJHfxIDKWrE
	 FP+1NqJOpZVc5JXm2K+pFv9r64h3RiOfUrYJjCQiZA18bFpUaSW1sF9l9OaEmgO8Dpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fr2DIaYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588D9606A334;
	Thu, 10 Dec 2026 00:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fr2DIaYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD0D1F00A1C;
	Thu, 10 Dec 2026 00:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861466;
	bh=FFpB/W3qqLNQVtnFH7BKmqmBJGmgeTOji+frumau6To=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fr2DIaYVnR7D6ysbz2Yflg3Qy1PC/aSSD5S9sgc+KPSETGoEgGraT6nhSNqEMoVjK
	 Ec8uPmJpzCMMLIcuukkfM4N8tEduqfJs6FXStqCGwzT17Ombf9gKXLaNCTy5lsdMB+
	 XhnFwZIFR1urlSTiY5TKyX5PQTFUILZl8sAud6W+DVLDCfxKYsNU8lFYVE8L6KfP30
	 EwTbjQtlktXnSsYzRQ4NObKh+8MoJLmFjfGRCekHomTwXLeUqADeqMAXLPaS5XGjfi
	 U6OzqtJ1UbZVA6AxN9W1TBhUoSNOTf3ij/jc/nJX+NaDewfmFBuygB2L0Y1Zp6WEIl
	 znhzJaA/WJT2A==
Subject:
 Re: [PATCH net-next v7 14/14] selftests: dpll: add reference leak tests
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 ivecera@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 00:11:05 +0000
Message-ID: <179686146543.3148.3674650203658850519@kernel.org>
In-Reply-To: <20261207120849.1074905-15-poros@redhat.com>
References: <20261207120849.1074905-15-poros@redhat.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] __dpll_ref_tracker_note_changed() in dpll_lib.sh creates a per-
  entry temporary file with mktemp…

--

selftests: dpll: add reference leak tests

This adds helpers to dpll_lib.sh that take a snapshot of the ref_tracker
debugfs entries of DPLL devices and pins before a test runs. Afterwards
they report any entry that is not in the snapshot and still holds
references. A throwaway probe device checks that the tracker works, and
the probe plus a leak check are added to dpll_stress.sh and to a new
dpll_reftrack.sh.

> diff --git a/tools/testing/selftests/drivers/dpll/dpll_lib.sh b/tools/testing/selftests/drivers/dpll/dpll_lib.sh
> index 8ee89a3fa4298..0668bdd286dc0 100644
> --- a/tools/testing/selftests/drivers/dpll/dpll_lib.sh
> +++ b/tools/testing/selftests/drivers/dpll/dpll_lib.sh

[ ... ]

> @@ -861,3 +879,407 @@ dpllsim_setup_standard_device()

[ ... ]

> +__dpll_ref_tracker_note_changed()
> +{
> +	local file=$1
> +	local entry name content hash tmp rest changed=""

[ ... ]

> +		tmp=$(mktemp "$DPLL_REF_SNAPSHOT_PREFIX.$$.XXXXXXXX") ||
> +			continue
> +		if { [ -z "$rest" ] || printf '%s\n' "$rest"; } > "$tmp" &&
> +		   echo "$name $hash" >> "$tmp" && mv "$tmp" "$file"; then
> +			changed="$changed $name"
> +		else
> +			rm -f "$tmp"
> +		fi
> +	done

[Severity: Low]
Can a SIGINT or SIGTERM leave this temporary file behind in
/run/dpll-selftest?

Suppose the signal arrives after the mktemp and before the mv. Bash runs
the INT/TERM trap of the script between commands, and that trap ends with
exit 1. Neither the mv nor the rm -f here then runs.

The cleanup the trap calls removes only the main snapshot file:

    dpll_ref_tracker_cleanup()
    {
        ...
        if [ -n "$REF_SNAPSHOT" ]; then
            rm -f "$REF_SNAPSHOT"
        fi
    }

The commit message says that "a later run removes whatever an interrupted
rewrite left behind". The sweep in dpll_ref_tracker_snapshot_file() does
match refsnap.<pid>.*. However, that sweep runs only from
dpll_test_ref_tracker_probe(), and only once debugfs and the ref_tracker
dir are available.

Could dpll_ref_tracker_cleanup() also remove
"$DPLL_REF_SNAPSHOT_PREFIX.$$."*, so that a run removes its own temporary
files on exit?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120849.1074905-1-poros%40redhat.com
