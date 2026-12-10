Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861458;
	b=Jdk+2X6+0OVfciEPTQUADl7Scv2Y4DJLWtTbDFSM1oi+/qDQRQmQaabLMlqFjazN1FW/
	 7UJSRcnAY6CrTLt0XC6oDJlaj6XyHk11xtjybOkSaNxryq3UbkDXDyZu43/VpHwmH6Vc4
	 mKADjd8VmdN3rIzVBw5Kg3BW5XXT+buvkDSZlVmPbin02JS9eH8M5YLeyFs5RKW4KwKD8
	 AWuJRnAJ4RZ0h8Z0EKNjpWrkqdlepjshMnuGkOuWam0zrr7Hrkw8PNzJoUT+5kz0cxXP4
	 bzep8dNW2wEehwTt3xNWc+elh0a8qgNJ3QHuFa9zY9hAinPz+cFVpHT1okb7gvHrw3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861458;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4sTMQv6Q4GtkQfihyAqwq7TCa8/I7caawKSj+xToNGs=;
	b=dW0MS0COb8xAC6yoiPsOLN0KmnSza1+iwnfBEU1mNRRU0ieULUJgeIOvnxjwU38meTaQ
	 lLxwO7Tnyw5lZgwTqO9QrQTg+ROuldlDC4j0mX27DjPO859nozo0DcfHXzJrqKithnfvo
	 M/IT8o3SdoNDRzh13geamkZJql1keq23Ngy5wz8y9JxD5YoWlz1hf2NxYg+QyD92xLnrG
	 L+moDqcT7Q966v8KI2yY+qkmslrC60vHR9x7SDcf8CKTDo4hA0Y9ziZ8abhuSsmZgpwTZ
	 eK2RGzxZX7wrl/HIEgxkjomjfttjJ8L4t29gYMefvaMPBiR8p9YM+Fhb54jvpZOAS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVg54IwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF6C606A329;
	Thu, 10 Dec 2026 00:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TVg54IwS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B561F00A11;
	Thu, 10 Dec 2026 00:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861458;
	bh=4sTMQv6Q4GtkQfihyAqwq7TCa8/I7caawKSj+xToNGs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TVg54IwSFIOcQ9k/pwDZdv2AQDO9yp72F31O9j0LMDRehPgOzD8xbKreFRWpDXtFt
	 XwGuGwcWPZYxX/EE0c/c9VkPLgUMtaMyjdfK1QmdOlbQQkPfPbTLiA18ibQkgY9LzR
	 VI9hZDjO32b0gRgByzdRNZDCGtBmrxPBvrFBfNjqbUdfGQXxD2u++PgdJI5UnbQaMS
	 PrJv7h7YBuURkO93AhkD5h8JTeh/zfpsnuLcitklX4RGV1yMy4bW0AmDcjfrP+Po/j
	 ZI+/SBMNi4/VBu6KiTLhAi+AfOjBzqpf7+cwvkyb8SHuor3Tt5qiVwS5WUd++FK7LP
	 88l2rDi+3SL6A==
Subject: Re: [PATCH net-next v7 02/14] selftests: dpll: add test library and
 device lifecycle tests
From: netdev-bot+sashiko@kernel.org
To: poros@redhat.com
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 ivecera@redhat.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 00:10:57 +0000
Message-ID: <179686145712.3148.13851967486718643287@kernel.org>
In-Reply-To: <20261207120849.1074905-3-poros@redhat.com>
References: <20261207120849.1074905-3-poros@redhat.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A device name stays recorded for a short time after its
  configfs directory has been removed.

--

selftests: dpll: add test library and device lifecycle tests

This adds a shell library for DPLL selftests that wraps the iproute2 dpll
tool and the dpllsim configfs interface. It also adds dpll_basic.sh, which
checks the mandatory netlink attributes of a device, and dpll_stress.sh,
which runs create/delete and deploy/undeploy loops against dpllsim.

> diff --git a/tools/testing/selftests/drivers/dpll/dpll_lib.sh b/tools/testing/selftests/drivers/dpll/dpll_lib.sh
> new file mode 100644
> index 0000000000000..4c1a2d33c9955
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/dpll/dpll_lib.sh
> @@ -0,0 +1,464 @@

[ ... ]

> +# Take the device offline and remove it. Every step is attempted even
> +# when an earlier one failed, the return value is non-zero when any did.
> +# A device that does not exist counts as deleted.
> +# A device this reports as deleted is dropped from DPLLSIM_CREATED_NAME,
> +# a cleanup handler that found its name there later would remove a
> +# directory someone else created under that name since.
> +dpllsim_delete_device()
> +{
> +	local dev_path="$DPLLSIM_CFG/$1"
> +	local ret=0
> +
> +	if [ -d "$dev_path" ]; then
> +		dpllsim_undeploy "$1" || ret=1
> +		rmdir "$dev_path" || ret=1
> +	fi
> +	if [ "$ret" -eq 0 ] && [ "$DPLLSIM_CREATED_NAME" = "$1" ]; then
> +		DPLLSIM_CREATED_NAME=""
> +	fi

[Severity: Medium]

Can the name still be recorded after its directory is gone?

rmdir is an external command. Bash holds back a trapped INT or TERM that
arrives while rmdir runs, and only runs the trap once rmdir returns. The
trap can then run before this line:

	DPLLSIM_CREATED_NAME=""

In that case cleanup() sees the name of a device that has already been
removed.

In dpll_stress.sh the gap is wider. test_rapid_create_delete() and
test_deploy_cycle() call untrack_device() only after
dpllsim_delete_device() has returned:

		if ! dpllsim_delete_device "$name"; then
			check_err 1 "failed to delete device (iteration $i)"
			break
		fi
		untrack_device "$name"

cleanup() then calls dpllsim_delete_device() on every entry in
CREATED_DEVICES and on DPLLSIM_CREATED_NAME:

	for dev in "${CREATED_DEVICES[@]}"; do
		dpllsim_delete_device "$dev" ||

Another dpllsim user might create a directory with the same name (std,
st or cycle followed by the clock-id) in that gap. Wouldn't the cleanup
then undeploy and rmdir that device?

The commit message says:

  A device name is recorded only once its directory exists and dropped
  again once the device is deleted, so that the cleanup cannot remove a
  directory another user created under that name.

v6 reordered the create side to close a window of the same kind. The
lock only keeps out other runs of these selftests, not other users of
/sys/kernel/config/dpllsim.

Could the delete side get a matching order? One option is to clear the
record and untrack the name before the rmdir, and to restore both if the
rmdir fails. The other is a comment saying that this window is accepted.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120849.1074905-1-poros%40redhat.com
